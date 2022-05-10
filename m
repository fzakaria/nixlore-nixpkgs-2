From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hydra-unstable: remove old assertion
Date: Tue, 10 May 2022 20:01:55 +0000
Message-ID: <172378.patch.be5b57be1b35@nixpkgs.nixlore.dev>
In-Reply-To: <172378@nixpkgs.nixlore.dev>
References: <172378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172378/commits/be5b57be1b3554ab554f9d9acd03169a81b14c59
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think nixpkgs will build with nix 1 anyway, so let's just remove this.
---
 pkgs/development/tools/misc/hydra/common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 2b0775afc373..5f99403218a2 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -15,10 +15,6 @@
 
 with stdenv;
 
-if lib.versions.major nix.version == "1"
-  then throw "This Hydra version doesn't support Nix 1.x"
-else
-
 let
   perlDeps = buildEnv {
     name = "hydra-perl-deps";
