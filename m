From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.camomile: add passthru.updateScript
Date: Fri, 07 Jul 2023 17:55:20 +0000
Message-ID: <242103.patch.aee1f9d84d4c@nixpkgs.nixlore.dev>
In-Reply-To: <242103@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103/commits/aee1f9d84d4c7dd01e51a4dd6a97812cfebba6d4
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camomile/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
index 00c1713f8a1b..2b98798e8dd1 100644
--- a/pkgs/development/ocaml-modules/camomile/default.nix
+++ b/pkgs/development/ocaml-modules/camomile/default.nix
@@ -1,4 +1,5 @@
-{ lib, fetchFromGitHub, buildDunePackage
+{ lib, fetchFromGitHub, nix-update-script
+, buildDunePackage
 , dune-site, camlp-streams
 }:
 
@@ -20,6 +21,8 @@ buildDunePackage rec {
     camlp-streams
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     inherit (src.meta) homepage;
     maintainers = [ lib.maintainers.vbgl ];
