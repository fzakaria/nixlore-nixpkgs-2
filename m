From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] par: fix static build
Date: Wed, 30 Dec 2020 11:48:32 +0000
Message-ID: <107961.patch.a5f92046ce8c@nixpkgs.nixlore.dev>
In-Reply-To: <107961@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961/commits/a5f92046ce8c563fe2f015464ef88255c20b42c7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change causes rebuild of both glibc and musl dynamic variants, but
no cascade rebuilds.
---
 pkgs/tools/text/par/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/par/default.nix b/pkgs/tools/text/par/default.nix
index 54b5e6566e87..d988b2bbbf55 100644
--- a/pkgs/tools/text/par/default.nix
+++ b/pkgs/tools/text/par/default.nix
@@ -18,7 +18,12 @@ stdenv.mkDerivation {
     })
   ];
 
-  buildPhase = ''make -f protoMakefile'';
+  makefile = "protoMakefile";
+  preBuild = ''
+    makeFlagsArray=+( CC="${stdenv.cc.targetPrefix}cc -c" \
+                      LINK1=${stdenv.cc.targetPrefix}cc   \
+                    )
+  '';
 
   installPhase = ''
     mkdir -p $out/bin
