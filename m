From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeffects: init module
Date: Sun, 06 Feb 2022 04:30:57 +0000
Message-ID: <158321.patch.4e6d5b46b270@nixpkgs.nixlore.dev>
In-Reply-To: <158321@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321/commits/4e6d5b46b2701186efae4dc3770a91d9ae8632db
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |  8 ++++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../desktops/pipewire/easyeffects.nix         | 45 +++++++++++++++++++
 4 files changed, 56 insertions(+)
 create mode 100644 nixos/modules/services/desktops/pipewire/easyeffects.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 0afeefa3b86d..811888e17243 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -207,6 +207,14 @@
           <link xlink:href="options.html#opt-services.headscale.enable">services.headscale</link>
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/wwmm/easyeffects">easyeffects</link>,
+          an audio effects filter for PipeWire applications. Available
+          as
+          <link xlink:href="options.html#opt-services.pipewire.easyeffects.enable">services.pipewire.easyeffects</link>
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.05-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 7813d4abd3ee..25fddd6fa0d7 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -62,6 +62,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [headscale](https://github.com/juanfont/headscale), an Open Source implementation of the [Tailscale](https://tailscale.io) Control Server. Available as [services.headscale](options.html#opt-services.headscale.enable)
 
+- [easyeffects](https://github.com/wwmm/easyeffects), an audio effects filter for PipeWire applications. Available as [services.pipewire.easyeffects](options.html#opt-services.pipewire.easyeffects.enable)
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Backward Incompatibilities {#sec-release-22.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8b45724b3c1..6b1f50b34df7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -362,6 +362,7 @@
   ./services/desktops/gsignond.nix
   ./services/desktops/gvfs.nix
   ./services/desktops/malcontent.nix
+  ./services/desktops/pipewire/easyeffects.nix
   ./services/desktops/pipewire/pipewire.nix
   ./services/desktops/pipewire/pipewire-media-session.nix
   ./services/desktops/pipewire/wireplumber.nix
diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
new file mode 100644
index 000000000000..d6cac8a90718
--- /dev/null
+++ b/nixos/modules/services/desktops/pipewire/easyeffects.nix
@@ -0,0 +1,45 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.pipewire.easyeffects;
+in
+{
+  meta.maintainers = with lib.maintainers; [ starcraft66 ];
+
+  options = {
+    services.pipewire.easyeffects = {
+      enable = lib.mkEnableOption "Audio effects for PipeWire applications.";
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.easyeffects;
+        defaultText = lib.literalExpression "pkgs.easyeffects";
+        description = ''
+          The easyeffects derivation to use.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.pipewire.enable && !config.hardware.pulseaudio.enable;
+        message = "Easyeffects requires Pipewire to be enabled and is not compatible with PulseAudio.";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.easyeffects = {
+      wantedBy = [ "pipewire.service" ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "com.github.wwmm.easyeffects";
+        ExecStart = "${cfg.package}/bin/easyeffects --gapplication-service";
+        Restart = "always";
+      };
+    };
+  };
+}
