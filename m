From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alternatives/blas: fix ILP64 check
Date: Wed, 15 Sep 2021 15:13:07 +0000
Message-ID: <138017.patch.20b905a8dfe4@nixpkgs.nixlore.dev>
In-Reply-To: <138017@nixpkgs.nixlore.dev>
References: <138017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138017/commits/20b905a8dfe4a65e18fce7fa9bd919f00ff3a9bd
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix allows for MKL ILP64 builds.
---
 pkgs/build-support/alternatives/blas/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
index cf880677fddc..2fab523f6a94 100644
--- a/pkgs/build-support/alternatives/blas/default.nix
+++ b/pkgs/build-support/alternatives/blas/default.nix
@@ -31,7 +31,6 @@ let
                        else stdenv.hostPlatform.extensions.sharedLibrary;
 
 
-  isILP64 = blasProvider.blas64 or false;
   blasImplementation = lib.getName blasProvider;
 
 in
