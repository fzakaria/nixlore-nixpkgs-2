From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] makeRustPlatform: add missing explicit argument
Date: Wed, 14 Dec 2022 17:56:36 +0000
Message-ID: <206109.patch.12c4c5b5680d@nixpkgs.nixlore.dev>
In-Reply-To: <206109@nixpkgs.nixlore.dev>
References: <206109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206109/commits/12c4c5b5680d91fc1eec0d1a34029d1eedacbd72
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/make-rust-platform.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index f61ba57d7b95..eaf558bdbd81 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -18,7 +18,9 @@ rec {
       fetchCargoTarball importCargoLock rustc;
   };
 
-  importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {};
+  importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {
+    inherit cargo;
+  };
 
   rustcSrc = callPackage ./rust-src.nix {
     inherit runCommand rustc;
