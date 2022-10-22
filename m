From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ocaml-recovery-parser: add update script
Date: Sat, 22 Oct 2022 23:13:47 +0000
Message-ID: <197290.patch.465bf9742fbe@nixpkgs.nixlore.dev>
In-Reply-To: <197290@nixpkgs.nixlore.dev>
References: <197290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197290/commits/465bf9742fbe6c45927b166839549c39e28a7754
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
index 19ce91574bff..7998d1e672a4 100644
--- a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
@@ -4,6 +4,7 @@
 , fix
 , menhirLib
 , menhirSdk
+, gitUpdater
 }:
 
 buildDunePackage rec {
@@ -26,6 +27,8 @@ buildDunePackage rec {
     menhirSdk
   ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "A simple fork of OCaml parser with support for error recovery";
     homepage = "https://github.com/serokell/ocaml-recovery-parser";
