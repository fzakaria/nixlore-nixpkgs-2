From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.prof_spacetime: mark as broken
Date: Mon, 17 Oct 2022 07:16:50 +0000
Message-ID: <196362.patch.2bc023ef3e52@nixpkgs.nixlore.dev>
In-Reply-To: <196362@nixpkgs.nixlore.dev>
References: <196362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196362/commits/2bc023ef3e527cf78669a95bc69e2507cd355fb0
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/prof_spacetime/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/prof_spacetime/default.nix b/pkgs/development/ocaml-modules/prof_spacetime/default.nix
index bfbd466bad67..3df59e329aaf 100644
--- a/pkgs/development/ocaml-modules/prof_spacetime/default.nix
+++ b/pkgs/development/ocaml-modules/prof_spacetime/default.nix
@@ -1,6 +1,7 @@
 { buildDunePackage
 , lib
 , fetchFromGitHub
+, ocaml
 , cmdliner
 , spacetime_lib
 , yojson
@@ -38,6 +39,7 @@ buildDunePackage rec {
     description = "A viewer for OCaml spacetime profiles";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.symphorien ];
+    broken = true; # 2022-10-20, doesn't work with updated lambda-term
     inherit (src.meta) homepage;
   };
 }
