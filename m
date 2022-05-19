From: "magnouvean" <c6af1d08-d039-472f-b890-6eaf2e96e961@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ferdium: build with normal mkFranzDerivation
Date: Thu, 19 May 2022 07:58:09 +0000
Message-ID: <173582.patch.f3fc1e66e32a@nixpkgs.nixlore.dev>
In-Reply-To: <173582@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582/commits/f3fc1e66e32ae8e411466c1cc60f65a2bba318a4
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/ferdium/default.nix     | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 5770b74a7537..77d24cb39430 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -1,20 +1,6 @@
-{ lib, mkFranzDerivation, fetchurl, xorg, xdg-utils, buildEnv, writeShellScriptBin }:
+{ lib, mkFranzDerivation, fetchurl, xorg, buildEnv }:
 
-let
-  mkFranzDerivation' = mkFranzDerivation.override {
-    xdg-utils = buildEnv {
-      name = "xdg-utils-for-ferdi";
-      paths = [
-        xdg-utils
-        (lib.hiPrio (writeShellScriptBin "xdg-open" ''
-          unset GDK_BACKEND
-          exec ${xdg-utils}/bin/xdg-open "$@"
-        ''))
-      ];
-    };
-  };
-in
-mkFranzDerivation' rec {
+mkFranzDerivation rec {
   pname = "ferdium";
   name = "Ferdium";
   version = "6.0.0-nightly.65";
