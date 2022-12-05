From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: fix compilation with config.gcc.arch = "skylake"
Date: Mon, 05 Dec 2022 15:16:26 +0000
Message-ID: <204647.patch.d546a40e3a28@nixpkgs.nixlore.dev>
In-Reply-To: <204647@nixpkgs.nixlore.dev>
References: <204647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204647/commits/d546a40e3a283a25598f24e48bc23c97f84a9ac0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 420f414da6f7..565fe1281b7f 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -41,7 +41,9 @@ stdenv.mkDerivation rec {
     ]
     # AArch64 has configurable page size up to 64k. The default configuration
     # for jemalloc only supports 4k page sizes.
-    ++ lib.optional stdenv.isAarch64 "--with-lg-page=16"
+    # depending on avx2 is just a guess, setting -march=skylake triggered the following assertion:
+    # src/psset.c:122: Failed assertion: "pind < PSSET_NPSIZES"
+    ++ lib.optional (stdenv.isAarch64 || stdenv.hostPlatform.avx2Support) "--with-lg-page=16"
     # See https://github.com/jemalloc/jemalloc/issues/1997
     # Using a value of 48 should work on both emulated and native x86_64-darwin.
     ++ lib.optional (stdenv.isDarwin && stdenv.isx86_64) "--with-lg-vaddr=48"
