From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beanstalkd: install manpage
Date: Thu, 10 Dec 2020 11:50:40 +0000
Message-ID: <106544.patch.1a069a9104fb@nixpkgs.nixlore.dev>
In-Reply-To: <106544@nixpkgs.nixlore.dev>
References: <106544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106544/commits/1a069a9104fbad6e74f1da3376f2c3a7a228ebf7
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/beanstalkd/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/beanstalkd/default.nix b/pkgs/servers/beanstalkd/default.nix
index aa5f79ff8f1b..d81feb3b72ef 100644
--- a/pkgs/servers/beanstalkd/default.nix
+++ b/pkgs/servers/beanstalkd/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, installShellFiles }:
+
 stdenv.mkDerivation rec {
   version = "1.12";
   pname = "beanstalkd";
 
-  installPhase=''make install "PREFIX=$out"'';
-
   src = fetchurl {
     url = "https://github.com/kr/beanstalkd/archive/v${version}.tar.gz";
     sha256 = "0gw8aygysnjzzfjgfzivy5vajla9adg2zcr4h8rrdf0xyykpwfpl";
@@ -12,6 +11,14 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "fortify" ];
 
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage doc/beanstalkd.1
+  '';
+
   meta = with stdenv.lib; {
     homepage = "http://kr.github.io/beanstalkd/";
     description = "A simple, fast work queue";
@@ -20,4 +27,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
   };
 }
-
