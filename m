From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mudlet: 4.12.0 -> 4.14.1
Date: Sun, 26 Dec 2021 17:38:18 +0000
Message-ID: <152258.patch.940963294c8f@nixpkgs.nixlore.dev>
In-Reply-To: <152258@nixpkgs.nixlore.dev>
References: <152258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152258/commits/940963294c8f0ff1135649cbd82f1f63f37760ea
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 139baece4a6f..907c756bc8fd 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -1,21 +1,29 @@
 { fetchFromGitHub, lib, stdenv, wrapQtAppsHook, git, pcre, pugixml, qtbase, libsForQt5, libsecret, qtmultimedia, qttools, yajl, libzip, hunspell
-, boost, libGLU, lua, cmake,  which, pkg-config, }:
+, boost, libGLU, lua, cmake,  which, pkg-config, fetchpatch }:
 
 let
   luaEnv = lua.withPackages(ps: with ps; [ luazip luafilesystem lrexlib-pcre luasql-sqlite3 lua-yajl luautf8 ]);
 in
 stdenv.mkDerivation rec {
   pname = "mudlet";
-  version = "4.12.0";
+  version = "4.14.1";
 
   src = fetchFromGitHub {
     owner = "Mudlet";
     repo = "Mudlet";
     rev = "Mudlet-${version}";
     fetchSubmodules = true;
-    sha256 = "023plm5mwm15xikmdh1mq3gx1n7y4a0r0kw9fvk3rvm9brm78hzp";
+    sha256 = "sha256-vpJoBvggcjR0rnMtRf47atKzDcfVHrtuEN5Y4rbaFyU=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-cmake-typo.patch";
+      url = "https://github.com/Mudlet/Mudlet/commit/07ac56f1ecd2a6ed4a9c1abe3564681480ceda6e.diff";
+      sha256 = "sha256-gDrEcf9k59y1rCu3MLi6oPHHQsF2JvHeuOiJtyJ79gE=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config cmake wrapQtAppsHook git qttools which ];
   buildInputs = [
     pcre pugixml qtbase libsForQt5.qtkeychain qtmultimedia luaEnv libsecret libzip libGLU yajl boost hunspell
