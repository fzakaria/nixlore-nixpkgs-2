From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: default to rust_1_65 on aarch64-linux
Date: Wed, 04 Jan 2023 19:56:49 +0000
Message-ID: <209078.patch.4dabbdd6141a@nixpkgs.nixlore.dev>
In-Reply-To: <209078@nixpkgs.nixlore.dev>
References: <209078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209078/commits/4dabbdd6141ac0fd3be66cd529320f8b8c639f73
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e854f9e0f933..43e9a3077ec4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15391,7 +15391,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
     llvm_14 = llvmPackages_14.libllvm;
   };
-  rust = rust_1_66;
+  rust = if (stdenv.isAarch64 && stdenv.isLinux) then rust_1_65 else rust_1_66;
 
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-minicargo = callPackage ../development/compilers/mrustc/minicargo.nix { };
@@ -15401,7 +15401,7 @@ with pkgs;
   };
 
   rustPackages_1_66 = rust_1_66.packages.stable;
-  rustPackages = rustPackages_1_66;
+  rustPackages = rust.packages.stable;
 
   inherit (rustPackages) cargo clippy rustc rustPlatform;
 
