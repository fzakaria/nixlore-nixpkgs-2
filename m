From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/37] pythonPackages: revert to python as parameter
Date: Tue, 03 Nov 2020 11:05:51 +0000
Message-ID: <102613.patch.5cbcd53d77c5@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/5cbcd53d77c509cdc1e7f33103ca52ec0a55379e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way we don't break poetry2nix.
---
 pkgs/development/interpreters/python/default.nix | 2 +-
 pkgs/top-level/python-packages.nix               | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index a7d30d020de5..c27a89d549c2 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -18,7 +18,7 @@ with pkgs;
     , self
     }: let
       pythonPackages = callPackage ../../../top-level/python-packages.nix {
-        python_ = self;
+        python = self;
         overrides = packageOverrides;
       };
     in rec {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94b13aae0a3a..55b286bb4bfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8,13 +8,14 @@
 
 { pkgs
 , stdenv
-, python_
+, python
 , overrides ? (self: super: {})
 }:
 
 with pkgs.lib;
 
 let
+  python_ = python;
   packages = ( self:
 
 let
