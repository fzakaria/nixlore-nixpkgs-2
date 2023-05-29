From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.oseq: 0.4 -> 0.5
Date: Mon, 29 May 2023 09:35:49 +0000
Message-ID: <234764.patch.d4815196cf7e@nixpkgs.nixlore.dev>
In-Reply-To: <234764@nixpkgs.nixlore.dev>
References: <234764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234764/commits/d4815196cf7e21908c012030d8331de49e78b40d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/c-cube/oseq/compare/v0.4...v0.5

Changelog: https://github.com/c-cube/oseq/releases/tag/v0.5
(cherry picked from commit 7135df8c663a7abaa2379f21bc118f5884a02244)
---
 pkgs/development/ocaml-modules/oseq/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/oseq/default.nix b/pkgs/development/ocaml-modules/oseq/default.nix
index cbe02de2ef11..ee726be7130a 100644
--- a/pkgs/development/ocaml-modules/oseq/default.nix
+++ b/pkgs/development/ocaml-modules/oseq/default.nix
@@ -1,21 +1,19 @@
 { lib, fetchFromGitHub, buildDunePackage
-, seq
 , containers, qcheck
 }:
 
 buildDunePackage rec {
-  version = "0.4";
+  version = "0.5";
   pname = "oseq";
 
   src = fetchFromGitHub {
     owner = "c-cube";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-FoCBvvPwa/dUCrgDEd0clEKAO7EcpedjaO4v+yUO874=";
+    hash = "sha256-JMIcRyciNvLOE1Gpin7CpcDNSmGYFxZWsDN0X6D/NVI=";
   };
 
-  propagatedBuildInputs = [ seq ];
-
+  minimalOCamlVersion = "4.08";
   duneVersion = "3";
 
   doCheck = true;
