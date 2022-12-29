From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: fix for updateScript
Date: Thu, 29 Dec 2022 16:48:44 +0000
Message-ID: <208254.patch.4f78490a5220@nixpkgs.nixlore.dev>
In-Reply-To: <208254@nixpkgs.nixlore.dev>
References: <208254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208254/commits/4f78490a52202a5d463896fa35d658cd1e9986e0
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 0e8f129f91f6..561def2d9bf5 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -54,7 +54,7 @@ in rec {
 
     updateScript = writeShellScript "update-wine-stable" (''
       ${updateScriptPreamble}
-      major=''${UPDATE_NIX_OLD_VERSION%.*}
+      major=''${UPDATE_NIX_OLD_VERSION%%.*}
       latest_stable=$(get_latest_wine_version "$major.0")
       latest_gecko=$(get_latest_lib_version wine-gecko)
 
@@ -86,7 +86,7 @@ in rec {
 
     updateScript = writeShellScript "update-wine-unstable" ''
       ${updateScriptPreamble}
-      major=''${UPDATE_NIX_OLD_VERSION%.*}
+      major=''${UPDATE_NIX_OLD_VERSION%%.*}
       latest_unstable=$(get_latest_wine_version "$major.x")
       latest_mono=$(get_latest_lib_version wine-mono)
 
