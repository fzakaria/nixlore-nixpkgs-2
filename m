From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-containers: bind container units to machined and dbus
Date: Sun, 25 Apr 2021 20:08:44 +0000
Message-ID: <120636.patch.a35234cef89c@nixpkgs.nixlore.dev>
In-Reply-To: <120636@nixpkgs.nixlore.dev>
References: <120636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120636/commits/a35234cef89ca32529dcfc8d0034e272950a57da
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently there's a race during system poweroff, between containers shutting
down via machinectl and machined/dbus being stopped. if machined or dbus are
stopped before the containers units can dispath their stop commands the commands
fail, leaving the containers alive. systemd will ultimately kill them hard after
the stop timeout, which can have unpleasant consequences.
---
 .../virtualisation/nixos-containers.nix       |  8 ++++-
 nixos/tests/containers-shutdown.nix           | 36 +++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/containers-shutdown.nix

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index f15d58758412..4001f4e38e53 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -737,6 +737,12 @@ in
     unit = {
       description = "Container '%i'";
 
+      # since the stop script uses machinectl we need both machined and dbus always available,
+      # otherwise the stop script will fail and cause the entire container to be killed hard
+      # after the stop timeout elapses.
+      after    = [ "systemd-machined.service" "dbus.service" ];
+      requires = [ "systemd-machined.service" "dbus.service" ];
+
       unitConfig.RequiresMountsFor = "/var/lib/containers/%i";
 
       path = [ pkgs.iproute2 ];
@@ -788,7 +794,7 @@ in
             {
               wantedBy = [ "machines.target" ];
               wants = [ "network.target" ];
-              after = [ "network.target" ];
+              after = unit.after ++ [ "network.target" ];
               restartTriggers = [
                 containerConfig.path
                 config.environment.etc."containers/${name}.conf".source
diff --git a/nixos/tests/containers-shutdown.nix b/nixos/tests/containers-shutdown.nix
new file mode 100644
index 000000000000..996d99ddcb52
--- /dev/null
+++ b/nixos/tests/containers-shutdown.nix
@@ -0,0 +1,36 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "containers-shutdown";
+
+  machine = { pkgs, ... }: {
+    containers.autostart = {
+      autoStart = true;
+      config = {};
+    };
+
+    containers.triggered = {
+      config = {};
+    };
+  };
+
+  testScript = ''
+    assert "autostart" in machine.succeed("nixos-container list")
+    assert "triggered" in machine.succeed("nixos-container list")
+
+    machine.wait_for_unit("machines.target")
+
+    # stopping either machined or dbus must stop all containers.
+
+    machine.succeed("nixos-container start triggered")
+    machine.systemctl("stop systemd-machined.service")
+    machine.wait_until_fails("systemctl is-active systemd-machined.service")
+    machine.fail("systemctl is-active container@active.service")
+    machine.fail("systemctl is-active container@triggered.service")
+
+    machine.systemctl("start container@autostart.service")
+    machine.succeed("nixos-container start triggered")
+    machine.succeed("systemctl stop dbus.service")
+    machine.wait_until_fails("systemctl is-active dbus.service")
+    machine.fail("systemctl is-active container@active.service")
+    machine.fail("systemctl is-active container@triggered.service")
+  '';
+})
