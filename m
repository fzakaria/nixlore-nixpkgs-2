From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arm-trusted-firmware: set unfreeIncludeHDCPBlob=false if not used
Date: Thu, 26 May 2022 06:51:53 +0000
Message-ID: <174686.patch.07b8bcbb3b6f@nixpkgs.nixlore.dev>
In-Reply-To: <174686@nixpkgs.nixlore.dev>
References: <174686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174686/commits/07b8bcbb3b6fea01e22327d503c21b15ec9cec1d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `unfreeIncludeHDCPBlob` parameter was introduced as a result of
this reviewer request:

  https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1032002903

The default value `unfreeIncludeHDCPBlob?true` causes a change in the
`meta.license` field for all of the subpackages within
`pkgs/misc/arm-trusted-firmware/`, and results in them needing
`NIXPKGS_ALLOW_NONFREE=1`.

For Rockchip platforms this change is unavoidable; we are correcting
an incorrect license declaration.  However for non-Rockchip platforms
the file `hdcp.bin` does not get included in the output.  Therefore we
can set `unfreeIncludeHDCPBlob=false` on these platforms and produce
no user-visible change in the resulting output, while preserving the
ability to build them without `NIXPKGS_ALLOW_NONFREE=1`.

Let's do that.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 49fdc7a829c5..7fd7c8b16d8d 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -12,6 +12,7 @@ let
             , extraMakeFlags ? []
             , extraMeta ? {}
             , version ? "2.6"
+            , _unfreeIncludeHDCPBlob ? unfreeIncludeHDCPBlob
             , ... } @ args:
            stdenv.mkDerivation ({
 
@@ -25,7 +26,7 @@ let
       sha256 = "sha256-qT9DdTvMcUrvRzgmVf2qmKB+Rb1WOB4p1rM+fsewGcg=";
     };
 
-    patches = lib.optionals (!unfreeIncludeHDCPBlob) [
+    patches = lib.optionals (!_unfreeIncludeHDCPBlob) [
       # this is a rebased version of https://gitlab.com/vicencb/kevinboot/-/blob/master/atf.patch
       ./remove-hdcp-blob.patch
     ];
@@ -60,7 +61,7 @@ let
     meta = with lib; {
       homepage = "https://github.com/ARM-software/arm-trusted-firmware";
       description = "A reference implementation of secure world software for ARMv8-A";
-      license = (if unfreeIncludeHDCPBlob then [ licenses.unfreeRedistributable ] else []) ++ [ licenses.bsd3 ];
+      license = (if _unfreeIncludeHDCPBlob then [ licenses.unfreeRedistributable ] else []) ++ [ licenses.bsd3 ];
       maintainers = with maintainers; [ lopsided98 ];
     } // extraMeta;
   } // builtins.removeAttrs args [ "extraMeta" ]);
@@ -88,12 +89,14 @@ in {
     platform = "sun50i_a64";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["build/${platform}/release/bl31.bin"];
+    _unfreeIncludeHDCPBlob = false;
   };
 
   armTrustedFirmwareAllwinnerH616 = buildArmTrustedFirmware rec {
     platform = "sun50i_h616";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["build/${platform}/release/bl31.bin"];
+    _unfreeIncludeHDCPBlob = false;
   };
 
   armTrustedFirmwareQemu = buildArmTrustedFirmware rec {
@@ -104,6 +107,7 @@ in {
       "build/${platform}/release/bl2.bin"
       "build/${platform}/release/bl31.bin"
     ];
+    _unfreeIncludeHDCPBlob = false;
   };
 
   armTrustedFirmwareRK3328 = buildArmTrustedFirmware rec {
@@ -125,5 +129,6 @@ in {
     platform = "gxbb";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = [ "build/${platform}/release/bl31.bin"];
+    _unfreeIncludeHDCPBlob = false;
   };
 }
