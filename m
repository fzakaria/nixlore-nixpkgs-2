From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: Add clipboard managers as runtime deps
Date: Wed, 13 Oct 2021 08:03:09 +0000
Message-ID: <141466.patch.0c839866a09b@nixpkgs.nixlore.dev>
In-Reply-To: <141466@nixpkgs.nixlore.dev>
References: <141466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141466/commits/0c839866a09bbc309648d026f9bf58b113fbfe1a
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ranger/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 4bd8a182d6f1..d03cce2e97bc 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -1,5 +1,5 @@
 { lib, fetchFromGitHub, python3Packages, file, less, highlight
-, imagePreviewSupport ? true, w3m }:
+, imagePreviewSupport ? true, w3m, wl-clipboard, xclip }:
 
 python3Packages.buildPythonApplication rec {
   pname = "ranger";
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
   LC_ALL = "en_US.UTF-8";
 
   checkInputs = with python3Packages; [ pytestCheckHook ];
-  propagatedBuildInputs = [ file ]
+  propagatedBuildInputs = [ file xclip wl-clipboard ]
     ++ lib.optionals (imagePreviewSupport) [ python3Packages.pillow ];
 
   preConfigure = ''
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
       --replace "set preview_images false" "set preview_images true"
   '';
 
-  meta =  with lib; {
+  meta = with lib; {
     description = "File manager with minimalistic curses interface";
     homepage = "https://ranger.github.io/";
     license = licenses.gpl3Only;
