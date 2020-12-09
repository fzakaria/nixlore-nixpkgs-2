From: "Michel Weitbrecht" <slothofanarchy1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] clamav-unofficial-sigs: 7.2 -> 7.2.1
Date: Wed, 09 Dec 2020 14:38:51 +0000
Message-ID: <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
In-Reply-To: <106453@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453/commits/7603e2c6b80d74e7b9eb7de9f76005415ded884f
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/clamav-unofficial-sigs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/clamav-unofficial-sigs.nix b/pkgs/tools/security/clamav-unofficial-sigs.nix
index 0d9bacdef2d7..085591b35923 100644
--- a/pkgs/tools/security/clamav-unofficial-sigs.nix
+++ b/pkgs/tools/security/clamav-unofficial-sigs.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchFromGitHub, makeWrapper, clamav, rsync, coreutils, gnutar, curl, gzip, dnsutils, gnupg, glibc, gawk, diffutils, bind }:
+{ stdenv, fetchFromGitHub, makeWrapper, clamav, rsync, coreutils, gnutar, gnugrep, curl, gzip, dnsutils, gnupg, glibc, gawk, diffutils }:
 
 stdenv.mkDerivation rec {
   pname = "clamav-unofficial-sigs";
-  version = "7.2";
+  version = "7.2.1";
 
   src = fetchFromGitHub {
     owner = "extremeshok";
     repo = "clamav-unofficial-sigs";
     rev = version;
-    sha256 = "sha256-KZh8f4BB31b4ZBOrp4z/+TCqsppa2cyfteM3OUVv57A=";
+    sha256 = "sha256-utGr7phrLyZojTVg1V2MnlhYmCBP6K6L4OYfug+/5D0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     ' > $out/etc/clamav-unofficial-sigs/os.conf
 
     wrapProgram $out/bin/clamav-unofficial-sigs \
-      --prefix PATH : "${stdenv.lib.makeBinPath [ clamav coreutils gzip rsync gnutar curl dnsutils bind.host gnupg glibc gawk diffutils ]}"
+      --prefix PATH : "${stdenv.lib.makeBinPath [ clamav coreutils gzip rsync gnutar gnugrep curl dnsutils gnupg glibc gawk diffutils ]}"
   '';
 
   meta = with stdenv.lib; {
