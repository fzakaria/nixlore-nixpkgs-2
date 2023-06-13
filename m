From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_ocamlPackages.bz2:_disable_for_OCaml_=E2=89=A5_5.0?=
Date: Tue, 13 Jun 2023 06:38:39 +0000
Message-ID: <237492.patch.7e7381271a09@nixpkgs.nixlore.dev>
In-Reply-To: <237492@nixpkgs.nixlore.dev>
References: <237492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237492/commits/7e7381271a093ac4c58c33fe171cfda624322e43
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a70967020f7a6d0584aa8058526d8a5cbf91cf87)
---
 pkgs/development/ocaml-modules/bz2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/bz2/default.nix b/pkgs/development/ocaml-modules/bz2/default.nix
index 835570dc9ab6..7e5f256a1a74 100644
--- a/pkgs/development/ocaml-modules/bz2/default.nix
+++ b/pkgs/development/ocaml-modules/bz2/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchFromGitLab, ocaml, findlib, bzip2, autoreconfHook }:
 
 if lib.versionOlder ocaml.version "4.02"
+|| lib.versionAtLeast ocaml.version "5.0"
 then throw "bz2 is not available for OCaml ${ocaml.version}"
 else
 
