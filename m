From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] plasma5Packages.kfilemetadata: refactor
Date: Mon, 24 Apr 2023 20:31:52 +0000
Message-ID: <228016.patch.5b36fa169886@nixpkgs.nixlore.dev>
In-Reply-To: <228016@nixpkgs.nixlore.dev>
References: <228016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228016/commits/5b36fa169886225e06aa3c1412f3fbf07ab74096
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/kfilemetadata/default.nix        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kfilemetadata/default.nix b/pkgs/development/libraries/kde-frameworks/kfilemetadata/default.nix
index 782b03322143..1bd1f115c6cb 100644
--- a/pkgs/development/libraries/kde-frameworks/kfilemetadata/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kfilemetadata/default.nix
@@ -1,5 +1,6 @@
 { mkDerivation
 , lib
+, stdenv
 , extra-cmake-modules
 , attr
 , ebook_tools
@@ -17,8 +18,9 @@
 mkDerivation {
   pname = "kfilemetadata";
   nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.isLinux [
     attr
+  ] ++ [
     ebook_tools
     exiv2
     ffmpeg
