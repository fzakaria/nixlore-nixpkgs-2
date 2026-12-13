From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openmoji-black: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:21:28 +0000
Message-ID: <602046.patch.d86a951b143a@nixpkgs.nixlore.dev>
In-Reply-To: <602046@nixpkgs.nixlore.dev>
References: <602046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602046/commits/d86a951b143a864e9288719993e726d63d41da3d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 107bcd8d78dc..3728fe72f158 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -56,6 +56,9 @@ stdenvNoCC.mkDerivation rec {
     ./build.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     fonttools
     nanoemoji
@@ -80,7 +83,8 @@ stdenvNoCC.mkDerivation rec {
   buildPhase = ''
     runHook preBuild
 
-    bash helpers/generate-fonts-runner.sh "$(pwd)/build" "${version}"
+    # Sourced in a subshell to see the format lists, which structuredAttrs does not export
+    (source helpers/generate-fonts-runner.sh "$(pwd)/build" "${version}")
 
     runHook postBuild
   '';
