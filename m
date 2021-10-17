From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.owncast: fix eval
Date: Sun, 17 Oct 2021 23:58:37 +0000
Message-ID: <142041.patch.f77f8941476a@nixpkgs.nixlore.dev>
In-Reply-To: <142041@nixpkgs.nixlore.dev>
References: <142041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142041/commits/f77f8941476a34efb88e088f64bcf0e36eb6c745
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is failing, but at least it evaluates now.

	curl: (7) Failed to connect to localhost port 8080: Connection refused
---
 nixos/tests/owncast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
index e54d2cc5dd48..4f156d07b12a 100644
--- a/nixos/tests/owncast.nix
+++ b/nixos/tests/owncast.nix
@@ -1,14 +1,14 @@
 { system ? builtins.currentSystem, config ? { }
 , pkgs ? import ../.. { inherit system config; } }:
 
-with import (nixpkgs + "/nixos/lib/testing-python.nix") { inherit system; };
+with import ../lib/testing-python.nix { inherit system; };
 makeTest {
   name = "owncast";
-  meta = with pkgs.stdenv.lib.maintainers; { maintainers = [ MayNiklas ]; };
+  meta = with pkgs.lib.maintainers; { maintainers = [ MayNiklas ]; };
 
   nodes = {
     client = { ... }: {
-      environment.systemPackages = [ curl ];
+      environment.systemPackages = with pkgs; [ curl ];
       services.owncast = { enable = true; };
     };
   };
