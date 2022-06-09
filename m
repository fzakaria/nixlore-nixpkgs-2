From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mmc-utils: fetchgit -> fetchzip
Date: Thu, 09 Jun 2022 11:25:26 +0000
Message-ID: <177016.patch.e3ca1880b90f@nixpkgs.nixlore.dev>
In-Reply-To: <177016@nixpkgs.nixlore.dev>
References: <177016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177016/commits/e3ca1880b90f2d14f7f0ffd1972a05b47e2c42cd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to download the full git history when a tarball is
available.
---
 pkgs/os-specific/linux/mmc-utils/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/mmc-utils/default.nix b/pkgs/os-specific/linux/mmc-utils/default.nix
index ae13cc299eb1..24249f9111d6 100644
--- a/pkgs/os-specific/linux/mmc-utils/default.nix
+++ b/pkgs/os-specific/linux/mmc-utils/default.nix
@@ -1,12 +1,11 @@
-{ lib, stdenv, fetchgit }:
+{ lib, stdenv, fetchzip }:
 
 stdenv.mkDerivation {
   pname = "mmc-utils";
   version = "2021-05-11";
 
-  src = fetchgit {
-    url = "git://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git";
-    rev = "43282e80e174cc73b09b81a4d17cb3a7b4dc5cfc";
+  src = fetchzip {
+    url = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git/snapshot/mmc-utils-43282e80e174cc73b09b81a4d17cb3a7b4dc5cfc.tar.gz";
     sha256 = "0l06ahmprqshh75pkdpagb8fgnp2bwn8q8hwp1yl3laww2ghm8i5";
   };
 
