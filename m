From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_ocamlPackages.twt:_disable_for_OCaml_=E2=89=A5_5.0?=
Date: Thu, 08 Jun 2023 11:45:47 +0000
Message-ID: <236639.patch.6796bc97cf77@nixpkgs.nixlore.dev>
In-Reply-To: <236639@nixpkgs.nixlore.dev>
References: <236639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236639/commits/6796bc97cf770c6697556f623c3ebc4ffc3d857f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6148c65f298053c44dc1d11c98e85e7b04794ef)
---
 pkgs/development/ocaml-modules/twt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/twt/default.nix b/pkgs/development/ocaml-modules/twt/default.nix
index 46822df31fc0..069cacb34079 100644
--- a/pkgs/development/ocaml-modules/twt/default.nix
+++ b/pkgs/development/ocaml-modules/twt/default.nix
@@ -1,5 +1,8 @@
 { lib, stdenv, fetchFromGitHub, ocaml, findlib }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
+  "twt is not available for OCaml ${ocaml.version}"
+
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-twt";
   version = "0.94.0";
