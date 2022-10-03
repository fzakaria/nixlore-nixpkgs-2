From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/58] jemalloc: fix building emulated x86_64-darwin on aarch64-darwin
Date: Mon, 03 Oct 2022 20:13:03 +0000
Message-ID: <194284.patch.7db3a9e6ab2b@nixpkgs.nixlore.dev>
In-Reply-To: <194284@nixpkgs.nixlore.dev>
References: <194284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194284/commits/7db3a9e6ab2b1101764839ba6648941712ab3fa8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f97ed85baeb95 from PR #193638)
It won't build on Hydra now; this should fix that.
https://hydra.nixos.org/build/193545147
---
 pkgs/development/libraries/jemalloc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 8ed9219fb7b4..c355b9f9004f 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
       "--disable-thp"
       "je_cv_thp=no"
     ]
+    # See https://github.com/jemalloc/jemalloc/issues/1997
+    # Using a value of 48 should work on both emulated and native x86_64-darwin.
+    ++ lib.optional (stdenv.isDarwin && stdenv.isx86_64) "--with-lg-vaddr=48"
   ;
 
   doCheck = true;
