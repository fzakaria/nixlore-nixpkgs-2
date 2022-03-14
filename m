From: "CrystalGamma" <user@talos-nixos.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: add lld to nativeBuildInputs to work around cc-wrapper bug
Date: Mon, 14 Mar 2022 19:04:00 +0000
Message-ID: <164151.patch.e97bec0bcce0@nixpkgs.nixlore.dev>
In-Reply-To: <164151@nixpkgs.nixlore.dev>
References: <164151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164151/commits/e97bec0bcce01f55e1a8080d9a19fbc8421236e4
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a hack to fix a build failure caused by clang running wasm-ld from
$PATH instead of its full path, where it isn't pulled in on some
architectures, e. g. powerpc64le.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index cace1829ccc5..58e597f96cc4 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -197,6 +197,7 @@ buildStdenv.mkDerivation ({
       cargo
       gnused
       llvmPackages.llvm # llvm-objdump
+      llvmPackages.lld
       makeWrapper
       nodejs
       perl
