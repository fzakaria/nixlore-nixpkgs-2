From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage: reintroduce dev output
Date: Wed, 30 Dec 2020 15:10:29 +0000
Message-ID: <107971.patch.03d886c58e2b@nixpkgs.nixlore.dev>
In-Reply-To: <107971@nixpkgs.nixlore.dev>
References: <107971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107971/commits/03d886c58e2b06ce57d6fa7be98ccad893e08922
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changed dune install directive to install libraries to the dev
output was removed by mistake.
---
 pkgs/development/ocaml-modules/mirage/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mirage/default.nix b/pkgs/development/ocaml-modules/mirage/default.nix
index 5160734e4f89..6b8bcb1fbe94 100644
--- a/pkgs/development/ocaml-modules/mirage/default.nix
+++ b/pkgs/development/ocaml-modules/mirage/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, alcotest
+{ lib, buildDunePackage, ocaml, alcotest
 , functoria, mirage-runtime, bos
 , ipaddr, astring, logs, stdlib-shims
 }:
@@ -28,6 +28,12 @@ buildDunePackage rec {
     alcotest
   ];
 
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix=$out --libdir=$dev/lib/ocaml/${ocaml.version}/site-lib/ ${pname}
+    runHook postInstall
+  '';
+
   meta = mirage-runtime.meta // {
     description = "The MirageOS library operating system";
   };
