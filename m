From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages.nix: add nixpkgsManual
Date: Thu, 13 Apr 2023 19:39:41 +0000
Message-ID: <226064.patch.5ce0279f85f7@nixpkgs.nixlore.dev>
In-Reply-To: <226064@nixpkgs.nixlore.dev>
References: <226064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226064/commits/5ce0279f85f71c5fc755d8ba7a148130c12d4466
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `flake.nix` has a special-case for this, so let's make it
accessible to non-flake users as well.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 183f5d121b06..df3541b79ad1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38441,6 +38441,8 @@ with pkgs;
 
   hjson-go = callPackage ../development/tools/hjson-go { };
 
+  nixpkgsManual = callPackage ../../doc { inherit pkgs; };
+
   epkowa = callPackage ../misc/drivers/epkowa { };
 
   utsushi = callPackage ../misc/drivers/utsushi { };
