From: "Eric Wolf" <ericwolf42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pgx: turn off nixpkgs-update auto update
Date: Sun, 05 Feb 2023 08:54:46 +0000
Message-ID: <214707.patch.88109e754798@nixpkgs.nixlore.dev>
In-Reply-To: <214707@nixpkgs.nixlore.dev>
References: <214707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214707/commits/88109e7547985b4214e9b8773644b9c98149cac5
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no users of cargo-pgx directly in nixpkgs yet
and the one user I know about (timecaledb-toolkit) needs
version 0.6.1 for some time, still.

See https://github.com/NixOS/nixpkgs/pull/186276
---
 pkgs/development/tools/rust/cargo-pgx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
index 004b6ed27543..f5bff8510487 100644
--- a/pkgs/development/tools/rust/cargo-pgx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgx/default.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 { lib, stdenv, fetchCrate, rustPlatform, pkg-config, openssl, Security }:
 
 rustPlatform.buildRustPackage rec {
