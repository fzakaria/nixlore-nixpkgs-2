From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: add dependencies of ReplayGain plugin
Date: Fri, 15 Sep 2023 04:34:04 +0000
Message-ID: <255222.patch.2afa0748b805@nixpkgs.nixlore.dev>
In-Reply-To: <255222@nixpkgs.nixlore.dev>
References: <255222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255222/commits/2afa0748b8056a2ccd10f2e36ff22755bb005178
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ReplayGain plugin is bundled with Picard but not enabled by default.
---
 pkgs/by-name/pi/picard/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index db9009ebaedf..5b0743076ce8 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -11,6 +11,9 @@
   enablePlayback ? true,
   gst_all_1,
 
+  enableReplayGain ? false,
+  rsgain,
+
   writableTmpDirAsHomeHook,
 }:
 
@@ -110,6 +113,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ''
   + lib.optionalString (pyqt5.multimediaEnabled) ''
     makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  ''
+  + lib.optionalString enableReplayGain ''
+    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ rsgain ]})
   '';
 
   meta = {
