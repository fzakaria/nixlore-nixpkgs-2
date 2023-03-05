From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.gmetadom:_disable_for_OCaml_=E2=89=A5?= =?utf-8?q?_4.14?=
Date: Sun, 05 Mar 2023 17:21:59 +0000
Message-ID: <219711.patch.13fb8d9ef984@nixpkgs.nixlore.dev>
In-Reply-To: <219711@nixpkgs.nixlore.dev>
References: <219711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219711/commits/13fb8d9ef984e5e0c1c059c3b300f42d07eb27c0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gmetadom is not compatible with GCC 12 & OCaml 4.14
---
 pkgs/development/ocaml-modules/gmetadom/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/gmetadom/default.nix b/pkgs/development/ocaml-modules/gmetadom/default.nix
index 4985459248ac..6f2c52b5eb5a 100644
--- a/pkgs/development/ocaml-modules/gmetadom/default.nix
+++ b/pkgs/development/ocaml-modules/gmetadom/default.nix
@@ -4,6 +4,9 @@ let
   pname = "gmetadom";
 in
 
+lib.throwIf (lib.versionAtLeast ocaml.version "4.14")
+  "${pname} is not available for OCaml ${ocaml.version}"
+
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
   version = "0.2.6";
