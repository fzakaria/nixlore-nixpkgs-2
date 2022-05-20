From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ber-metaocaml: make useX11 be a parameter rather than a let-binding
Date: Fri, 20 May 2022 22:38:26 +0000
Message-ID: <173814.patch.662a15ed9f67@nixpkgs.nixlore.dev>
In-Reply-To: <173814@nixpkgs.nixlore.dev>
References: <173814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173814/commits/662a15ed9f67ccf777971cf3346f1a2c5b97782a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows callers to choose the value of useX11 themselves, for
example in config.nix.
---
 pkgs/development/compilers/ocaml/ber-metaocaml.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml.nix b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
index edb3c2e385f6..0825c2db6603 100644
--- a/pkgs/development/compilers/ocaml/ber-metaocaml.nix
+++ b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
@@ -2,10 +2,10 @@
 , ncurses
 , libX11, xorgproto, buildEnv
 , fetchpatch
+, useX11 ? stdenv.hostPlatform.isx86
 }:
 
 let
-   useX11 = stdenv.hostPlatform.isx86;
    x11deps = [ libX11 xorgproto ];
    inherit (lib) optionals;
 
