From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: add additional url for CVE-2022-39028 patch
Date: Thu, 29 Sep 2022 18:25:23 +0000
Message-ID: <193558.patch.9fe3e4911e3a@nixpkgs.nixlore.dev>
In-Reply-To: <193558@nixpkgs.nixlore.dev>
References: <193558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193558/commits/9fe3e4911e3a08112f5dc100b3a07aa7f0d2b44d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one would like to think sources.debian.org considered these
permalinks
---
 pkgs/tools/networking/inetutils/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
index c6362f544691..182d89266509 100644
--- a/pkgs/tools/networking/inetutils/default.nix
+++ b/pkgs/tools/networking/inetutils/default.nix
@@ -18,7 +18,10 @@ stdenv.mkDerivation rec {
     ./inetutils-1_9-PATH_PROCNET_DEV.patch
     (fetchpatch {
       name = "CVE-2022-39028.patch";
-      url = "https://sources.debian.org/data/main/i/inetutils/2%3A2.3-5/debian/patches/inetutils-telnetd-EC_EL_null_deref.patch";
+      urls = [
+        "https://sources.debian.org/data/main/i/inetutils/2%3A2.3-5/debian/patches/inetutils-telnetd-EC_EL_null_deref.patch"
+        "https://sources.debian.org/data/main/i/inetutils/2%3A2.3-6/debian/patches/inetutils-telnetd-EC_EL_null_deref.patch"
+      ];
       sha256 = "sha256-NYNDbEk3q3EhQdJaR12JBbnjJIRRpOcKLBF/EJJPiGU=";
     })
   ];
