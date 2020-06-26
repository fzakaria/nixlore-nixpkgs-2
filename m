From: "Pepe Iborra" <pepeiborra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Disable doHaddockInterfaces by default
Date: Fri, 26 Jun 2020 07:49:26 +0000
Message-ID: <91557.patch.361ef35ff0d7@nixpkgs.nixlore.dev>
In-Reply-To: <91557@nixpkgs.nixlore.dev>
References: <91557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91557/commits/361ef35ff0d7ff20b03359d8b939c7d7651fbac2
X-GitHub-Login: pepeiborra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 170442681efe..565a85ddd74f 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -53,7 +53,7 @@ in
 , maintainers ? []
 , doCoverage ? false
 , doHaddock ? !(ghc.isHaLVM or false)
-, doHaddockInterfaces ? stdenv.lib.versionAtLeast ghc.version "8.12"
+, doHaddockInterfaces ? false
 , passthru ? {}
 , pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchmarkPkgconfigDepends ? []
 , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? [], testFrameworkDepends ? []
