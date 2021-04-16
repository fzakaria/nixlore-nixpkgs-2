From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/hibernate: use static netcat
Date: Fri, 16 Apr 2021 01:06:48 +0000
Message-ID: <119587.patch.25ff12b7a5ce@nixpkgs.nixlore.dev>
In-Reply-To: <119587@nixpkgs.nixlore.dev>
References: <119587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119587/commits/25ff12b7a5cefea0ee9d33d2814dafe16b495cec
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attempts to make this test a little bit more robust: it's
inherently a bit janky, because the Nix store is only available over 9P
and the mount doesn't get resumed properly across reboots, but this
tries to make the best of it.

I _think_ what was happening before was that under some situations some
parts of the netcat binary were being paged out, and the attempt to
demand-page them back in was leading to... problems. Sometimes the test
would pass, sometimes it wouldn't.

Switching to using a static binary, which is then explicitly copied to
and run from /tmp seems to make this test pass much more robustly - at
least, I haven't been able to make it fail after running it 100 times in
this configuration.
---
 nixos/tests/hibernate.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 8251c6e7ef85..5eecaf606a65 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -13,7 +13,10 @@ import ./make-test-python.nix (pkgs: {
 
       networking.firewall.allowedTCPPorts = [ 4444 ];
 
-      systemd.services.listener.serviceConfig.ExecStart = "${pkgs.netcat}/bin/nc -l 4444 -k";
+      systemd.services.listener.script = ''
+        cp ${pkgs.pkgsStatic.netcat}/bin/nc /tmp/nc
+        exec /tmp/nc -k -l 4444
+      '';
     };
 
     probe = { pkgs, ...}: {
@@ -25,18 +28,22 @@ import ./make-test-python.nix (pkgs: {
   # Therefore, machine just hangs on any Nix store access.
   # To work around it we run a daemon which listens to a TCP connection and
   # try to connect to it as a test.
+  # To make absolutely sure that we don't depend on paging things in from the
+  # now-inaccessible Nix store, we use a statically-linked version of netcat
+  # that we copy to /tmp.
 
   testScript =
     ''
       machine.start()
+      probe.start()
       machine.wait_for_unit("multi-user.target")
       machine.succeed("mkswap /dev/vdb")
       machine.succeed("swapon -a")
       machine.start_job("listener")
       machine.wait_for_open_port(4444)
+      probe.wait_for_unit("multi-user.target")
       machine.succeed("systemctl hibernate &")
       machine.wait_for_shutdown()
-      probe.wait_for_unit("multi-user.target")
       machine.start()
       probe.wait_until_succeeds("echo test | nc machine 4444 -N")
     '';
