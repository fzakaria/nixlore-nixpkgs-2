From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] busybox: Use fetchzip instead of fetchTarball to get the dispatcher script
Date: Tue, 07 Jul 2020 14:09:34 +0000
Message-ID: <92581.patch.b657c899d6fd@nixpkgs.nixlore.dev>
In-Reply-To: <92581@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581/commits/b657c899d6fd5a09c3619302a20b63683a66f0f2
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/busybox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index f1b008b21032..60b4a582d528 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPackages, fetchurl
+{ stdenv, lib, buildPackages, fetchurl, fetchzip
 , enableStatic ? false
 , enableMinimal ? false
 # Allow forcing musl without switching stdenv itself, e.g. for our bootstrapping:
@@ -33,7 +33,7 @@ let
   '';
 
   debianName = "busybox_1.30.1-5";
-  debianTarball = fetchTarball {
+  debianTarball = fetchzip {
     url = "http://deb.debian.org/debian/pool/main/b/busybox/${debianName}.debian.tar.xz";
     sha256 = "03m4rvs2pd0hj0mdkdm3r4m1gh0bgwr0cvnqds297xnkfi5s01nx";
   };
