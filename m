From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRustPackage: move cacert to buildInputs
Date: Thu, 15 Dec 2022 06:57:26 +0000
Message-ID: <206195.patch.3cffc19c3703@nixpkgs.nixlore.dev>
In-Reply-To: <206195@nixpkgs.nixlore.dev>
References: <206195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206195/commits/3cffc19c3703f51e2b866c348c2e6e092ca993e2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cacert doesn't have any binary parts; it does not make sense to have it in
nativeBuildInputs. Its home sould be buildInputs.

It probably shouldn't be in there either as I can't imagine it being a general
requirement for rust packages and any package that depends on cacert should do
so explicitly. I don't have the experience with the rust packages set to know
whether that's the case, so let's err on the side of caution.
---
 pkgs/build-support/rust/build-rust-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index dabca88e3772..f1bb6e2e08d9 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
       inherit cargo-auditable;
     })
   ] ++ [
-    cacert
     cargoBuildHook
     (if useNextest then cargoNextestHook else cargoCheckHook)
     cargoInstallHook
@@ -132,6 +131,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
   ];
 
   buildInputs = buildInputs
+    ++ [ cacert ] # FIXME Is this actually needed?
     ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
 
   patches = cargoPatches ++ patches;
