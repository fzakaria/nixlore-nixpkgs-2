From: "Michel Weitbrecht" <slothofanarchy1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Apply suggestions from code review
Date: Wed, 09 Dec 2020 14:38:49 +0000
Message-ID: <106453.patch.fc145e9210e1@nixpkgs.nixlore.dev>
In-Reply-To: <106453@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453/commits/fc145e9210e19a06bc52ec7b4e545a1d940819fa
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../services/security/clamav-unofficial-sigs.nix   |  2 +-
 pkgs/tools/security/clamav-unofficial-sigs.nix     | 14 +++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
index 7c1cf4610fb6..89def1a536cc 100644
--- a/nixos/modules/services/security/clamav-unofficial-sigs.nix
+++ b/nixos/modules/services/security/clamav-unofficial-sigs.nix
@@ -42,7 +42,7 @@ in {
       description = "Update unofficial ClamAV signatures";
 
       serviceConfig = {
-        ExecStart = "${pkgs.clamav-unofficial-sigs}/bin/clamav-unofficial-sigs.sh";
+        ExecStart = "${pkgs.clamav-unofficial-sigs}/bin/clamav-unofficial-sigs";
         User = "${cfg.user}";
         Group = "${cfg.group}";
         StateDirectory = "clamav-unofficial-sigs";
diff --git a/pkgs/tools/security/clamav-unofficial-sigs.nix b/pkgs/tools/security/clamav-unofficial-sigs.nix
index d373efdb8403..0d9bacdef2d7 100644
--- a/pkgs/tools/security/clamav-unofficial-sigs.nix
+++ b/pkgs/tools/security/clamav-unofficial-sigs.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, makeWrapper, clamav, rsync, coreutils, gnutar, curl, gzip, dnsutils, gnupg, glibc, gawk, diffutils, bind }:
+{ stdenv, fetchFromGitHub, makeWrapper, clamav, rsync, coreutils, gnutar, curl, gzip, dnsutils, gnupg, glibc, gawk, diffutils, bind }:
 
 stdenv.mkDerivation rec {
   pname = "clamav-unofficial-sigs";
@@ -7,18 +7,17 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "extremeshok";
     repo = "clamav-unofficial-sigs";
-    rev = "${version}";
+    rev = version;
     sha256 = "sha256-KZh8f4BB31b4ZBOrp4z/+TCqsppa2cyfteM3OUVv57A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/etc/clamav-unofficial-sigs
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/etc/clamav-unofficial-sigs
 
-    cp clamav-unofficial-sigs.sh $out/bin
-    chmod +x $out/bin/clamav-unofficial-sigs.sh
+    cp clamav-unofficial-sigs.sh $out/bin/clamav-unofficial-sigs
+    chmod +x $out/bin/clamav-unofficial-sigs
 
     cp config/master.conf $out/etc/clamav-unofficial-sigs
 
@@ -34,7 +33,8 @@ stdenv.mkDerivation rec {
     user_configuration_complete="yes"
     ' > $out/etc/clamav-unofficial-sigs/os.conf
 
-    wrapProgram $out/bin/clamav-unofficial-sigs.sh --prefix PATH : "${lib.makeBinPath [ clamav coreutils gzip rsync gnutar curl dnsutils bind.host gnupg glibc gawk diffutils ]}"
+    wrapProgram $out/bin/clamav-unofficial-sigs \
+      --prefix PATH : "${stdenv.lib.makeBinPath [ clamav coreutils gzip rsync gnutar curl dnsutils bind.host gnupg glibc gawk diffutils ]}"
   '';
 
   meta = with stdenv.lib; {
