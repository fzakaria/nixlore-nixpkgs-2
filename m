From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] nixos/activation/bootspec: DocBook -> Markdown, add description for extensions field
Date: Mon, 09 May 2022 19:16:40 +0000
Message-ID: <172237.patch.97f657c742a6@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/97f657c742a60ff272881528268b1af7b10b6938
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootspec.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 2d4f7158dd46..cf74244b43b4 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -64,11 +64,20 @@ let
 in
 {
   options.boot.bootspec = {
-    enable = lib.mkEnableOption "Enable generation of RFC-0125 bootspec in $system/bootspec, e.g. /run/current-system/bootspec";
+    enable = lib.mkEnableOption (lib.mdDoc "Enable generation of RFC-0125 bootspec in $system/bootspec, e.g. /run/current-system/bootspec");
+
     extensions = lib.mkOption {
       type = lib.types.attrs;
-      default = {};
+      default = { };
+      description = lib.mdDoc ''
+        User-defined data that extends the bootspec document.
+
+        To reduce incompatibility and prevent names from clashing
+        between applications, it is **highly recommended** to use a
+        unique namespace for your extensions.
+      '';
     };
+
     # This will be run as a part of the `systemBuilder` in ./top-level.nix. This
     # means `$out` points to the output of `config.system.build.toplevel` and can
     # be used for a variety of things (though, for now, it's only used to report
@@ -77,10 +86,12 @@ in
       internal = true;
       default = schemas.v1.generator;
     };
+
     validator = lib.mkOption {
       internal = true;
       default = schemas.v1.validator;
     };
+
     filename = lib.mkOption {
       internal = true;
       default = schemas.v1.filename;
