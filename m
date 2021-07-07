From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rebar3-release: remove name attribute
Date: Wed, 07 Jul 2021 04:22:41 +0000
Message-ID: <129498.patch.b97a23cdd527@nixpkgs.nixlore.dev>
In-Reply-To: <129498@nixpkgs.nixlore.dev>
References: <129498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129498/commits/b97a23cdd5270794300ea295a88e874e69e7099e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlang-ls/default.nix | 5 +++--
 pkgs/development/beam-modules/erlfmt/default.nix    | 2 +-
 pkgs/development/beam-modules/rebar3-release.nix    | 7 +++----
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
index 4e9461dc743b..7635e46237b4 100644
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ b/pkgs/development/beam-modules/erlang-ls/default.nix
@@ -12,8 +12,9 @@ let
       });
     });
   };
-in rebar3Relx {
-  name = "erlang-ls";
+in
+rebar3Relx {
+  pname = "erlang-ls";
   inherit version;
   src = fetchFromGitHub {
     inherit owner repo;
diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
index c903906802e3..da577f2264c0 100644
--- a/pkgs/development/beam-modules/erlfmt/default.nix
+++ b/pkgs/development/beam-modules/erlfmt/default.nix
@@ -1,7 +1,7 @@
 { fetchFromGitHub, rebar3Relx, lib }:
 
 rebar3Relx rec {
-  name = "erlfmt";
+  pname = "erlfmt";
   version = "1.0.0";
   releaseType = "escript";
   src = fetchFromGitHub {
diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index 4b473b13acae..59771c340295 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -5,8 +5,7 @@
 , lib
 }:
 
-{ name ? null
-, pname ? name
+{ pname
 , version
 , src
 , beamDeps ? [ ]
@@ -27,7 +26,7 @@ with lib;
 
 let
   shell = drv: stdenv.mkDerivation {
-    name = "interactive-shell-${drv.name}";
+    name = "interactive-shell-${drv.pname}";
     buildInputs = [ drv ];
   };
 
@@ -101,7 +100,7 @@ let
       } // meta;
 
       passthru = ({
-        packageName = name;
+        packageName = pname;
         env = shell self;
       } // (if attrs ? passthru then attrs.passthru else { }));
     } // customPhases);
