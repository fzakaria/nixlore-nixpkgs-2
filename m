From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Sat, 08 May 2021 19:04:40 +0000
Message-ID: <122231.patch.5e8af9a89e0c@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231/commits/5e8af9a89e0ce1e56764eb0ff79cf78736db5fcc
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many buildRustPackage-based derivations require libiconv as a build
input on Darwin. This is caused by `libc` unconditionally linking
against libiconv. However, this was recently changed:

https://github.com/rust-lang/libc/pull/2150

We will probably see this dependency disappear over the coming months
once a new `libc` crate version is released and other crates adopt
this new version.

Since this is already an optional dependency and it will disappear
in the coming time, we should probably not unconditionally add it
to all Rust crates.
---
 pkgs/build-support/rust/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 940bd09425d2..abe902f91190 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -14,7 +14,6 @@
 , git
 , rust
 , rustc
-, libiconv
 , windows
 }:
 
@@ -119,7 +118,6 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
   ];
 
   buildInputs = buildInputs
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
 
   patches = cargoPatches ++ patches;
