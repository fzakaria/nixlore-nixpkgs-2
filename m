From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] apply a workaround
Date: Sat, 16 Jan 2021 21:52:28 +0000
Message-ID: <109571.patch.387d37cd81dd@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571/commits/387d37cd81ddc5ea29dc0ea71f71c7fde2f26588
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is supposed to improve testing

frobbed from https://github.com/dfinity/motoko/issues/3041
---
 pkgs/development/interpreters/wasmtime/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 02b7cdeaca81..745ae431beed 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -19,6 +19,10 @@ rustPlatform.buildRustPackage rec {
    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
   LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
 
+  configurePhase = ''
+    export HOME=$TMP;
+  '';
+
   doCheck = true;
 
   meta = with lib; {
