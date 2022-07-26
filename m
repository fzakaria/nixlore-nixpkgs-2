From: "Craftman7" <zezetta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ctop: init
Date: Tue, 26 Jul 2022 22:37:28 +0000
Message-ID: <183032.patch.620b8a2ff086@nixpkgs.nixlore.dev>
In-Reply-To: <183032@nixpkgs.nixlore.dev>
References: <183032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183032/commits/620b8a2ff08636b73b081144512b45484098aeb7
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  6 ++++
 .../manual/release-notes/rl-2211.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ctop.nix               | 33 +++++++++++++++++++
 4 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/programs/ctop.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index be3adc4d3bed..ebe91f88204b 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -376,6 +376,12 @@
           dbus service.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          A module for monitoring containers was added under the name
+          <literal>programs.ctop</literal>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 3f9afe13f1d9..66e821d1157a 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -136,4 +136,6 @@ Use `configure.packages` instead.
 
 - There is a new module for the `xfconf` program (the Xfce configuration storage system), which has a dbus service.
 
+- A module for monitoring containers was added under the name `programs.ctop`.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3010a213705b..81e37761fdde 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -145,6 +145,7 @@
   ./programs/cnping.nix
   ./programs/command-not-found/command-not-found.nix
   ./programs/criu.nix
+  ./programs/ctop.nix
   ./programs/dconf.nix
   ./programs/digitalbitbox/default.nix
   ./programs/dmrconfig.nix
diff --git a/nixos/modules/programs/ctop.nix b/nixos/modules/programs/ctop.nix
new file mode 100644
index 000000000000..07b338601d48
--- /dev/null
+++ b/nixos/modules/programs/ctop.nix
@@ -0,0 +1,33 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+
+let
+  cfg = config.programs.ctop;
+in
+
+{
+  options.programs.ctop = {
+    package = mkOption {
+      type = types.package;
+      default = pkgs.ctop;
+      defaultText = "pkgs.ctop";
+      description = ''
+        The ctop package that should be used.
+      '';
+    };
+
+    enable = mkEnableOption "ctop";
+
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+    ];
+  };
+
+  meta.maintainers = with maintainers; [ Crafter ];
+
+}
