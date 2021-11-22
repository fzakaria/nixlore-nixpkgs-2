From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/podman: Fix AppArmor support
Date: Mon, 22 Nov 2021 05:18:43 +0000
Message-ID: <146969.patch.6fa5772e99f9@nixpkgs.nixlore.dev>
In-Reply-To: <146969@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969/commits/6fa5772e99f9338ef21f1c6b410dd3d8f288513e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Podman generates and loads its AppArmor profile at runtime, for this is
needs `apparmor_parser` to be in $PATH.

Podman detects at runtime if /etc/apparmor.d/tunables/global is present
and, if so, `include`s it in the runtime-generated profile. If it’s not
found then it does not, but then the profile fails to load successfully
because `…/abstractions/base` *is* found and that implicitly depends on
`…/tunables/global`.

Prevent future breakage with a dedicated test for Podman AppArmor
confinement with the default profile.
---
 .../modules/virtualisation/podman/default.nix |  5 ++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/podman/apparmor.nix               | 63 +++++++++++++++++++
 .../virtualization/podman/default.nix         |  1 +
 4 files changed, 70 insertions(+)
 create mode 100644 nixos/tests/podman/apparmor.nix

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 94fd727a4b56..a61c090bd475 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -127,6 +127,7 @@ in
   config = lib.mkIf cfg.enable (lib.mkMerge [
     {
       environment.systemPackages = [ cfg.package ]
+        ++ lib.optional config.security.apparmor.enable pkgs.apparmor-parser
         ++ lib.optional cfg.dockerCompat dockerCompat;
 
       environment.etc."cni/net.d/87-podman-bridge.conflist".source = net-conflist;
@@ -141,6 +142,10 @@ in
         };
       };
 
+      security.apparmor.includes."tunables/global" = ''
+        include "${pkgs.apparmor-profiles}/etc/apparmor.d/tunables/global"
+      '';
+
       systemd.packages = [ cfg.package ];
 
       systemd.services.podman.serviceConfig = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 06305460c6ac..3b862427fb16 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -370,6 +370,7 @@ in
   plotinus = handleTest ./plotinus.nix {};
   podgrab = handleTest ./podgrab.nix {};
   podman = handleTestOn ["x86_64-linux"] ./podman/default.nix {};
+  podman-apparmor = handleTestOn ["x86_64-linux"] ./podman/apparmor.nix {};
   podman-dnsname = handleTestOn ["x86_64-linux"] ./podman/dnsname.nix {};
   podman-tls-ghostunnel = handleTestOn ["x86_64-linux"] ./podman/tls-ghostunnel.nix {};
   pomerium = handleTestOn ["x86_64-linux"] ./pomerium.nix {};
diff --git a/nixos/tests/podman/apparmor.nix b/nixos/tests/podman/apparmor.nix
new file mode 100644
index 000000000000..426c9da74eb6
--- /dev/null
+++ b/nixos/tests/podman/apparmor.nix
@@ -0,0 +1,63 @@
+# This test runs podman and checks AppArmor default confinement
+
+import ../make-test-python.nix (
+  { pkgs, lib, ... }: {
+    name = "podman-apparmor";
+    meta = with lib; {
+      maintainers = teams.podman.members + (with maintainers; [amarshall]);
+    };
+
+    nodes = {
+      podman =
+        { pkgs, ... }: {
+          virtualisation.podman.enable = true;
+          security.apparmor.enable = true;
+
+          users.users.alice = {
+            isNormalUser = true;
+            home = "/home/alice";
+            description = "Alice Foobar";
+            extraGroups = [ "podman" ];
+          };
+        };
+    };
+
+    testScript = ''
+      import shlex
+
+
+      def su_cmd(cmd, user = "alice"):
+          cmd = shlex.quote(cmd)
+          return f"su {user} -l -c {cmd}"
+
+
+      with subtest("Run container as root"):
+          podman.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          podman.succeed(
+              "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+          )
+          podman.succeed("podman ps | grep sleeping")
+          podman.succeed("podman inspect sleeping -f '{{.AppArmorProfile}}' | grep -v unconfined | grep -E '^.+$'")
+          podman.succeed("podman stop sleeping")
+          podman.succeed("podman rm sleeping")
+
+
+      # create systemd session for rootless
+      podman.succeed("loginctl enable-linger alice")
+
+
+      with subtest("Run container rootless"):
+          podman.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+          podman.succeed(
+              su_cmd(
+                  "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+              )
+          )
+          # AppArmor not supported rootless, but container should run
+          podman.succeed(su_cmd("podman inspect sleeping -f '{{.AppArmorProfile}}' | grep -E '^$'"))
+          podman.succeed(su_cmd("podman ps | grep sleeping"))
+          podman.succeed(su_cmd("podman stop sleeping"))
+          podman.succeed(su_cmd("podman rm sleeping"))
+    '';
+  }
+)
diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 0dad4d9123dc..783a62078be8 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -79,6 +79,7 @@ buildGoModule rec {
     inherit (nixosTests) podman;
     # related modules
     inherit (nixosTests)
+      podman-apparmor
       podman-tls-ghostunnel
       podman-dnsname
       ;
