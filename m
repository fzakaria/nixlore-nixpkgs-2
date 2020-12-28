From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sonic: install manpage
Date: Mon, 28 Dec 2020 01:52:06 +0000
Message-ID: <107773.patch.7ad26114959e@nixpkgs.nixlore.dev>
In-Reply-To: <107773@nixpkgs.nixlore.dev>
References: <107773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107773/commits/7ad26114959eaa2992baf0e15e00ac6aec80868f
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sonic/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sonic/default.nix b/pkgs/development/libraries/sonic/default.nix
index 41b88b7f310e..a868400c97b6 100644
--- a/pkgs/development/libraries/sonic/default.nix
+++ b/pkgs/development/libraries/sonic/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, fftw }:
+{ stdenv, fetchFromGitHub, fftw, installShellFiles }:
 
 stdenv.mkDerivation {
   pname = "sonic";
@@ -15,8 +15,14 @@ stdenv.mkDerivation {
     sed -i "s,^PREFIX=.*,PREFIX=$out," Makefile
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [ fftw ];
 
+  postInstall = ''
+    installManPage sonic.1
+  '';
+
   meta = with stdenv.lib; {
     description = "Simple library to speed up or slow down speech";
     homepage = "https://github.com/waywardgeek/sonic";
