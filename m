From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] screen: Fix patch fetch URL
Date: Thu, 03 Feb 2022 18:35:10 +0000
Message-ID: <158019.patch.6a5850edaa52@nixpkgs.nixlore.dev>
In-Reply-To: <158019@nixpkgs.nixlore.dev>
References: <158019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158019/commits/6a5850edaa525513ba1e6f1ba65aba32b3312922
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/screen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index dd61b82d4080..578d36820660 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       # Fixes denial of services in encoding.c, remove > 4.8.0
       name = "CVE-2021-26937.patch";
-      url = "https://salsa.debian.org/debian/screen/-/raw/master/debian/patches/99_CVE-2021-26937.patch";
+      url = "https://salsa.debian.org/debian/screen/-/raw/4f7494f943e8941528e651bd967fa3f837435140/debian/patches/99_CVE-2021-26937.patch";
       sha256 = "05f3p1c7s83nccwkhmavjzgaysxnvq41c7jffs31ra65kcpabqy0";
     })
   ] ++ lib.optional stdenv.hostPlatform.isMusl
