From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alacritty: init
Date: Mon, 03 Oct 2022 14:45:15 +0000
Message-ID: <194233.patch.4e3b923db4fa@nixpkgs.nixlore.dev>
In-Reply-To: <194233@nixpkgs.nixlore.dev>
References: <194233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194233/commits/4e3b923db4fae3591d9ed7770899adcc38c8c9f9
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  7 +++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/alacritty.nix          | 45 +++++++++++++++++++
 4 files changed, 55 insertions(+)
 create mode 100644 nixos/modules/programs/alacritty.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index ad08caf3ce5c..b51ebf2e72ad 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -210,6 +210,13 @@
           <link linkend="opt-services.prometheus.sachet.enable">services.prometheus.sachet</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/alacritty/alacritty">alacritty</link>,
+          a cross-platform, OpenGL terminal emulator. Available as
+          <link linkend="opt-programs.alacritty.enable">programs.alacritty</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/leetronics/infnoise">infnoise</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 85c35b993ac4..20a594d551c4 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -76,6 +76,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [Sachet](https://github.com/messagebird/sachet/), an SMS alerting tool for the Prometheus Alertmanager. Available as [services.prometheus.sachet](#opt-services.prometheus.sachet.enable).
 
+- [alacritty](https://github.com/alacritty/alacritty), a cross-platform, OpenGL terminal emulator. Available as [programs.alacritty](#opt-programs.alacritty.enable).
+
 - [infnoise](https://github.com/leetronics/infnoise), a hardware True Random Number Generator dongle.
   Available as [services.infnoise](options.html#opt-services.infnoise.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dec66e395aad..0b0be54c10c7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -126,6 +126,7 @@
   ./programs/_1password.nix
   ./programs/_1password-gui.nix
   ./programs/adb.nix
+  ./programs/alacritty.nix
   ./programs/appgate-sdp.nix
   ./programs/atop.nix
   ./programs/ausweisapp.nix
diff --git a/nixos/modules/programs/alacritty.nix b/nixos/modules/programs/alacritty.nix
new file mode 100644
index 000000000000..e52d55a7dc99
--- /dev/null
+++ b/nixos/modules/programs/alacritty.nix
@@ -0,0 +1,45 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.alacritty;
+in
+
+{
+  options = {
+    programs.alacritty = {
+      enable = mkEnableOption (lib.mdDoc "alacritty");
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.alacritty;
+        defaultText = literalExpression "pkgs.alacritty";
+        description = lib.mdDoc "The alacritty package to use";
+      };
+
+      config = mkOption {
+        type = with types; attrsOf anything;
+        default = { };
+        example = {
+          cursor.style = "Beam";
+          font.size = 8;
+        };
+        description = lib.mdDoc ''
+          Configuration for alacritty. See
+          <https://github.com/alacritty/alacritty/blob/master/alacritty.yml>
+          for more information.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+      etc."xdg/alacritty/alacritty.yml".text = generators.toYAML { } cfg.config;
+    };
+  };
+
+  meta.maintainers = with maintainers; [ figsoda ];
+}
