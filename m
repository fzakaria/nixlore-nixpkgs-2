From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.jst-config: fetch upstream patch
Date: Mon, 28 Mar 2022 05:49:03 +0000
Message-ID: <166033.patch.f9d0937e014a@nixpkgs.nixlore.dev>
In-Reply-To: <166033@nixpkgs.nixlore.dev>
References: <166033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166033/commits/f9d0937e014aaf7249102b8d9370501045b00a8a
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/166033#issuecomment-1104695149
---
 pkgs/development/ocaml-modules/janestreet/0.15.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.15.nix b/pkgs/development/ocaml-modules/janestreet/0.15.nix
index bc2f2f24e0a9..3f3ee5ae88f4 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.15.nix
@@ -410,6 +410,13 @@ with self;
     hash = "1lxqsj5k3v8p7g802vj1xc6bs5wrfpszh3q61xvpcd42pf3ahma9";
     meta.description = "Compile-time configuration for Jane Street libraries";
     buildInputs = [ dune-configurator ppx_assert stdio ];
+    patches = [
+      # remove on next release
+      (fetchpatch {
+        url = "https://github.com/janestreet/jst-config/commit/e5fdac6e5df9ba93e014a4d2db841fdbf209446f.patch";
+        sha256 = "sha256-8hVC76z5ilYD/++xRHVswy/l+zzDt63jH4hfSJ/rPaA=";
+      })
+    ];
   };
 
   ocaml-compiler-libs = janePackage {
