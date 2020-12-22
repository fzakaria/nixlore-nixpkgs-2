From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Tue, 22 Dec 2020 21:07:33 +0000
Message-ID: <107423.patch.2d202349b056@nixpkgs.nixlore.dev>
In-Reply-To: <107423@nixpkgs.nixlore.dev>
References: <107423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107423/commits/2d202349b056c15c96620af00693877f07f5169d
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/libctemplate/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libctemplate/default.nix b/pkgs/development/libraries/libctemplate/default.nix
index 97d67c8f1738..29da6d51a065 100644
--- a/pkgs/development/libraries/libctemplate/default.nix
+++ b/pkgs/development/libraries/libctemplate/default.nix
@@ -5,7 +5,6 @@ stdenv.mkDerivation rec {
 
   version = "2.4";
 
-
   src = fetchFromGitHub {
     owner = "OlafvdSpek";
     repo = "ctemplate";
@@ -19,7 +18,9 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
-  preConfigure = "./autogen.sh";
+  preConfigure = ''
+    ./autogen.sh
+  '';
 
   meta = {
     description = "A simple but powerful template language for C++";
