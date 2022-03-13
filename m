From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nixos: systemd-user: allow additional upstream user units
Date: Sun, 13 Mar 2022 16:07:39 +0000
Message-ID: <164016.patch.0e665d181500@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/0e665d181500da4836a1d3ab64464e5ff1e3574a
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it is only possible to add upstream _system_ units. The option
systemd.additionalUpstreamSystemUnits can be used for this.

However, this was not yet possible for systemd.user. In a similar
fashion this was added to systemd-user.nix.

This is intended to have other modules add upstream units.
---
 nixos/modules/system/boot/systemd/user.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index dcab7edf4931..295f236e2474 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -44,7 +44,7 @@ let
     "systemd-tmpfiles-setup.service"
     "timers.target"
     "xdg-desktop-autostart.target"
-  ];
+  ] ++ config.systemd.additionalUpstreamUserUnits;
 in {
   options = {
     systemd.user.extraConfig = mkOption {
@@ -104,6 +104,15 @@ in {
       type = with types; attrsOf (submodule [ { options = timerOptions; } unitConfig ] );
       description = "Definition of systemd per-user timer units.";
     };
+
+    systemd.additionalUpstreamUserUnits = mkOption {
+      default = [];
+      type = types.listOf types.str;
+      example = [];
+      description = ''
+        Additional user units shipped with systemd that shall be enabled.
+      '';
+    };
   };
 
   config = {
