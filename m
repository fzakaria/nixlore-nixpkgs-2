From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-auditable: mark broken if cross
Date: Sat, 22 Apr 2023 20:56:43 +0000
Message-ID: <227683.patch.758ae7d4f44e@nixpkgs.nixlore.dev>
In-Reply-To: <227683@nixpkgs.nixlore.dev>
References: <227683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683/commits/758ae7d4f44e7d0544f4b57debdbd1d385c9ea3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo-auditable.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
index 34549e1982ed..49968cc899ba 100644
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable.nix
@@ -1,4 +1,6 @@
-{ lib, fetchFromGitHub, makeRustPlatform, rustc, cargo, installShellFiles }:
+{ lib
+, stdenv
+, fetchFromGitHub, makeRustPlatform, rustc, cargo, installShellFiles }:
 
 let
   args = rec {
@@ -25,6 +27,7 @@ let
       changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${version}/cargo-auditable/CHANGELOG.md";
       license = with licenses; [ mit /* or */ asl20 ];
       maintainers = with maintainers; [ figsoda ];
+      broken = stdenv.hostPlatform != stdenv.buildPlatform;
     };
   };
 
