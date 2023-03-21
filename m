From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yewtube: 2.9.2 -> 2.10.1
Date: Tue, 21 Mar 2023 16:32:36 +0000
Message-ID: <222381.patch.bfcb48388aae@nixpkgs.nixlore.dev>
In-Reply-To: <222381@nixpkgs.nixlore.dev>
References: <222381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222381/commits/bfcb48388aae477c065bf0e194fe7513148a5a03
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yewtube/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/yewtube/default.nix b/pkgs/applications/misc/yewtube/default.nix
index c7dc0b6071b0..13dabe296b3d 100644
--- a/pkgs/applications/misc/yewtube/default.nix
+++ b/pkgs/applications/misc/yewtube/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yewtube";
-  version = "2.9.2";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
-    owner = "iamtalhaasghar";
+    owner = "mps-youtube";
     repo = "yewtube";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5+0OaoUan9IFEqtMvpvtkfpd7IbFJhG52oROER5TY20=";
+    hash = "sha256-1qYHgMp9OZQuKDycvVwp0ADvF8xNY668JvRMVIE/dko=";
   };
 
   postPatch = ''
@@ -16,8 +16,6 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace mps_youtube/__init__.py \
       --replace "from pip._vendor import pkg_resources" "" \
       --replace "__version__ =" "__version__ = '${version}' #"
-    # https://github.com/iamtalhaasghar/yewtube/pull/105
-    sed -ie '/pyreadline/d' requirements.txt
   '';
 
   propagatedBuildInputs = with python3Packages; [
@@ -25,6 +23,7 @@ python3Packages.buildPythonApplication rec {
     requests
     youtube-search-python
     yt-dlp
+    pylast
   ];
 
   checkInputs = with python3Packages; [
@@ -41,7 +40,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Terminal based YouTube player and downloader, forked from mps-youtube";
-    homepage = "https://github.com/iamtalhaasghar/yewtube";
+    homepage = "https://github.com/mps-youtube/yewtube";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ fgaz koral ];
   };
