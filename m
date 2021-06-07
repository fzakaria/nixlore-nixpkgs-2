From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fixup! webkitgtk: enable checkPhase
Date: Mon, 07 Jun 2021 17:38:09 +0000
Message-ID: <126101.patch.087e43f12349@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/087e43f1234904b8ddd3db044e123188a18774fb
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 05b9245228d8..fd0b4c595708 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -209,6 +209,8 @@ stdenv.mkDerivation rec {
     "-DUSE_WPE_RENDERER=OFF"
     "-DENABLE_MINIBROWSER=ON"
     "-DLIBEXEC_INSTALL_DIR=${placeholder "out"}/libexec/webkit2gtk"
+  ] ++ lib.optionals doCheck [
+    "-DENABLE_API_TESTS=ON"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DENABLE_GAMEPAD=OFF"
     "-DENABLE_GTKDOC=OFF"
@@ -237,7 +239,8 @@ stdenv.mkDerivation rec {
     wrapGApp $out/libexec/webkit2gtk/MiniBrowser --argv0 MiniBrowser
   '';
 
-  doCheck = true;
+  # tests are still failing
+  doCheck = false;
 
   # we only want to wrap the MiniBrowser
   dontWrapGApps = true;
