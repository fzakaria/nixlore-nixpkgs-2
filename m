From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] hydra-unstable: drop with stdenv from top
Date: Tue, 10 May 2022 20:01:56 +0000
Message-ID: <172378.patch.33b01d51040d@nixpkgs.nixlore.dev>
In-Reply-To: <172378@nixpkgs.nixlore.dev>
References: <172378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172378/commits/33b01d51040d917513d81b42c3d4048a8b0cd9d1
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't appear to be needed and can make it harder to read the build description.
---
 pkgs/development/tools/misc/hydra/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 5f99403218a2..2314f5f9f64f 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -13,8 +13,6 @@
 , glibcLocales
 }:
 
-with stdenv;
-
 let
   perlDeps = buildEnv {
     name = "hydra-perl-deps";
