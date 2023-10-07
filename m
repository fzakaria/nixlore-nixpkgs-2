From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: add failing test for dnsmasq+resolved
Date: Sat, 07 Oct 2023 22:23:52 +0000
Message-ID: <259644.patch.6214c6b1c5ca@nixpkgs.nixlore.dev>
In-Reply-To: <259644@nixpkgs.nixlore.dev>
References: <259644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259644/commits/6214c6b1c5cab0b586481b1f96f08b8f0f034dc8
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When both dnsmasq and systemd-resolved are enabled, dnsmasq fails to
start because resolved is already listening on port 53. This config
allows the test to pass:

    {
      services.dnsmasq.settings.bind-interfaces = true;
    }

The intent of this test is to prepare for the transition to networkd
where systemd-resolved will be enabled by default.
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/dnsmasq-resolved.nix | 35 ++++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 nixos/tests/dnsmasq-resolved.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index da788cc159c8..f5ffa5432139 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -226,6 +226,7 @@ in {
   dnscrypt-proxy2 = handleTestOn ["x86_64-linux"] ./dnscrypt-proxy2.nix {};
   dnscrypt-wrapper = runTestOn ["x86_64-linux"] ./dnscrypt-wrapper;
   dnsdist = handleTest ./dnsdist.nix {};
+  dnsmasq-resolved = handleTest ./dnsmasq-resolved.nix {};
   doas = handleTest ./doas.nix {};
   docker = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker.nix {};
   docker-rootless = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker-rootless.nix {};
diff --git a/nixos/tests/dnsmasq-resolved.nix b/nixos/tests/dnsmasq-resolved.nix
new file mode 100644
index 000000000000..2c847d303d73
--- /dev/null
+++ b/nixos/tests/dnsmasq-resolved.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+{
+  name = "dnsmasq-resolved";
+  meta.maintainers = [ lib.maintainers.majiir ];
+
+  nodes = {
+    client = { ... }: {
+      services.dnsmasq.enable = true;
+      services.resolved.enable = true;
+      environment.systemPackages = [ pkgs.dig ];
+    };
+  };
+
+  testScript = ''
+    client.wait_for_unit("dnsmasq.service")
+
+    with subtest("Querying dnsmasq works"):
+      reply = client.succeed("dig +noall +answer client @127.0.0.1")
+      assert (
+          "192.168.1.1" in reply
+      ), f""""
+      The reply does not contain the expected IP address. Reply:
+          {reply}"""
+
+    client.wait_for_unit("systemd-resolved.service")
+
+    with subtest("Querying resolved works"):
+      reply = client.succeed("dig +noall +answer client @127.0.0.53")
+      assert (
+          "192.168.1.1" in reply
+      ), f""""
+      The reply does not contain the expected IP address. Reply:
+          {reply}"""
+  '';
+})
