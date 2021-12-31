From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prosody: Add Jitsi modules using withJitsiModules = true
Date: Fri, 31 Dec 2021 07:21:35 +0000
Message-ID: <152890.patch.4d9d2024ef8a@nixpkgs.nixlore.dev>
In-Reply-To: <152890@nixpkgs.nixlore.dev>
References: <152890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152890/commits/4d9d2024ef8a9aeab4c90b72b9d44af14464a1f6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xmpp/prosody/default.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 1e60f430586f..91fe5900ae52 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, libidn, openssl, makeWrapper, fetchhg
+{ stdenv, fetchurl, lib, libidn, openssl, makeWrapper, fetchhg, fetchFromGitHub
 , lua
 , nixosTests
 , withLibevent ? true
@@ -6,7 +6,8 @@
 # use withExtraLibs to add additional dependencies of community modules
 , withExtraLibs ? [ ]
 , withOnlyInstalledCommunityModules ? [ ]
-, withCommunityModules ? [ ] }:
+, withCommunityModules ? (lib.optionals withJitsiModules ["auth_token"])
+, withJitsiModules ? true }:
 
 with lib;
 
@@ -17,6 +18,7 @@ let
     ]
     ++ lib.optional withLibevent p.luaevent
     ++ lib.optional withDBI p.luadbi
+    ++ lib.optionals withJitsiModules [p.luadbi-sqlite3 p.basexx p.otp p.luatz p.luajwtjitsi]
   );
 in
 stdenv.mkDerivation rec {
@@ -47,6 +49,17 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
+
+  # Be sure to update this whenever jitsi-meet is updated.
+  jitsiMeet = if withJitsiModules then
+    fetchFromGitHub {
+      owner = "jitsi";
+      repo = "jitsi-meet";
+      rev = "5675";
+      sha256 = "qPv7lhKxALq3gYVF8y8ooAB8AljxrpBQ4V4rLTJ6x3I=";
+    }
+    else null;
+
   buildInputs = [
     luaEnv libidn openssl
   ]
@@ -68,6 +81,7 @@ stdenv.mkDerivation rec {
       ${concatMapStringsSep "\n" (module: ''
         cp -r $communityModules/mod_${module} $out/lib/prosody/modules/
       '') (lib.lists.unique(nixosModuleDeps ++ withCommunityModules ++ withOnlyInstalledCommunityModules))}
+      ${lib.optionalString withJitsiModules "cp -R $jitsiMeet/resources/prosody-plugins/* $out/lib/prosody/modules/"}
       wrapProgram $out/bin/prosody \
         --prefix LUA_PATH ';' "$LUA_PATH" \
         --prefix LUA_CPATH ';' "$LUA_CPATH"
