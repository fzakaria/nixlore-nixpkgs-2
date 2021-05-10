From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-analyzer: use `revert = true` instead of patchFlags
Date: Mon, 10 May 2021 18:09:32 +0000
Message-ID: <122474.patch.563daa7b8828@nixpkgs.nixlore.dev>
In-Reply-To: <122474@nixpkgs.nixlore.dev>
References: <122474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122474/commits/563daa7b8828e66b51eb58d0edbb047ad3013678
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rust-analyzer/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index 0b9ab284d934..8d4ae0ac369c 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -16,18 +16,19 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-oz6FqRMEUUTS4X2XhpWjp2JIgl1A6wQv2OU8auwUoVM=";
   };
 
-  patchFlags = [ "-Rp1" ];
   patches = [
     # Revert updates which require rust 1.52.0.
     # We currently have rust 1.51.0 in nixpkgs.
     # https://github.com/rust-analyzer/rust-analyzer/pull/8718
     (fetchpatch {
       url = "https://github.com/rust-analyzer/rust-analyzer/pull/8718/commits/607d8a2f61e56fabb7a3bc5132592917fcdca970.patch";
-      sha256 = "sha256-ekbeTx+q4QMgQ55SsaeWTBh4Gm87/FuaVIfUIZeDHqw=";
+      sha256 = "sha256-g1yyq/XSwGxftnqSW1bR5UeMW4gW28f4JciGvwQ/n08=";
+      revert = true;
     })
     (fetchpatch {
       url = "https://github.com/rust-analyzer/rust-analyzer/pull/8718/commits/6a16ec52aa0d91945577c99cdf421b303b59301e.patch";
-      sha256 = "sha256-W1pBE1qP8pepQWDKxdSWytsc9I2SVutf1YHOPfrLK7E=";
+      sha256 = "sha256-n7Ew/0fG8zPaMFCi8FVLjQZwJSaczI/QoehC6pDLrAk=";
+      revert = true;
     })
   ];
 
