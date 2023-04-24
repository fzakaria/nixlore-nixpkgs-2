From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-auditable-cargo-wrapper: Use writeScriptBin with runtimeShell instead of writeShellScriptBin
Date: Mon, 24 Apr 2023 22:11:41 +0000
Message-ID: <228038.patch.6125152d7c33@nixpkgs.nixlore.dev>
In-Reply-To: <228038@nixpkgs.nixlore.dev>
References: <228038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228038/commits/6125152d7c3363a23807b70ec221985c14daeaa1
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to fix cross-compiling.
---
 .../compilers/rust/cargo-auditable-cargo-wrapper.nix         | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix b/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
index b50097d5e66b..8933b54d177e 100644
--- a/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
@@ -1,6 +1,7 @@
-{ lib, writeShellScriptBin, cargo, cargo-auditable }:
+{ lib, buildPackages, writeScriptBin, cargo, cargo-auditable }:
 
-(writeShellScriptBin "cargo" ''
+(writeScriptBin "cargo" ''
+  #!${buildPackages.runtimeShell} -e
   export PATH="${lib.makeBinPath [ cargo cargo-auditable ]}:$PATH"
   CARGO_AUDITABLE_IGNORE_UNSUPPORTED=1 exec cargo auditable "$@"
 '') // {
