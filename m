From: "Dmytro Shkyra" <dmytro.shkyra@ukr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix: Cannot download pam-krb5-4.9.tar.gz
Date: Thu, 01 Apr 2021 17:06:45 +0000
Message-ID: <118265.patch.54c59ffe8864@nixpkgs.nixlore.dev>
In-Reply-To: <118265@nixpkgs.nixlore.dev>
References: <118265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118265/commits/54c59ffe88646d34eee18489a9f0f9be15fad7e3
X-GitHub-Login: dshkyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change pam-krb5 version to 4.10 as
https://archives.eyrie.org/software/kerberos/pam-krb5-4.9.tar.gz
doesn't exists anymore.

Fixes #118254.
---
 pkgs/os-specific/linux/pam_krb5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_krb5/default.nix b/pkgs/os-specific/linux/pam_krb5/default.nix
index 8abfe5fee9d6..c0b8ce272d7a 100644
--- a/pkgs/os-specific/linux/pam_krb5/default.nix
+++ b/pkgs/os-specific/linux/pam_krb5/default.nix
@@ -1,11 +1,11 @@
 { lib, stdenv, fetchurl, pam, kerberos }:
 
 stdenv.mkDerivation rec {
-  name = "pam-krb5-4.9";
+  name = "pam-krb5-4.10";
 
   src = fetchurl {
     url = "https://archives.eyrie.org/software/kerberos/${name}.tar.gz";
-    sha256 = "0kzz6mjkzw571pkv684vyczhl874f6p7lih3dj7s764gxdxnv4y5";
+    sha256 = "09wzxd5zrj5bzqpb01qf148npj5k8hmd2bx2ij1qsy40hdxqyq79";
   };
 
   buildInputs = [ pam kerberos ];
