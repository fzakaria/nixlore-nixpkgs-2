From: =?utf-8?q?Paul_Lie=CC=81tar?= <paul@lietar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq: enable coqide on darwin
Date: Fri, 12 Mar 2021 12:13:57 +0000
Message-ID: <116049.patch.74cf5db96b2c@nixpkgs.nixlore.dev>
In-Reply-To: <116049@nixpkgs.nixlore.dev>
References: <116049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116049/commits/74cf5db96b2c1e77d0dc13145489e174604c0035
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was disabled a while ago, when itstool was broken on darwin.
Now that itstool works again, it can be re-enabled.
---
 pkgs/applications/science/logic/coq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 8713abe4bcff..be597725f493 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -8,7 +8,7 @@
 { lib, stdenv, fetchzip, writeText, pkg-config, gnumake42
 , customOCamlPackages ? null
 , ocamlPackages_4_05, ocamlPackages_4_09, ocamlPackages_4_10, ncurses
-, buildIde ? !(stdenv.isDarwin && lib.versionAtLeast version "8.10")
+, buildIde ? true
 , glib, gnome3, wrapGAppsHook
 , csdp ? null
 , version, coq-version ? null,
