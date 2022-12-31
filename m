From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_tools: enable for OCaml 5 & use dune 3
Date: Sat, 31 Dec 2022 08:50:05 +0000
Message-ID: <208470.patch.22b34b92a3a7@nixpkgs.nixlore.dev>
In-Reply-To: <208470@nixpkgs.nixlore.dev>
References: <208470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208470/commits/22b34b92a3a7867decdd4af2eb2801c0b1e3c328
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a73951c53002da3ccc3f110fcdbe584b6a46397)
---
 pkgs/development/ocaml-modules/ppx_tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
index cc525d1d1e95..d3af0ea154ea 100644
--- a/pkgs/development/ocaml-modules/ppx_tools/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -34,6 +34,7 @@ let param =
   "4.12" = v6_6;
   "4.13" = v6_6;
   "4.14" = v6_6;
+  "5.0" = v6_6;
 }.${ocaml.meta.branch};
 in
 
@@ -56,6 +57,7 @@ then
   buildDunePackage {
     inherit pname src meta;
     inherit (param) version buildInputs nativeBuildInputs;
+    duneVersion = "3";
 
     strictDeps = true;
   }
