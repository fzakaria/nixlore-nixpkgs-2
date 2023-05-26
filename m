From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] prismlauncher: allow empty msaClientID
Date: Fri, 26 May 2023 00:48:27 +0000
Message-ID: <234104.patch.b1089768f3da@nixpkgs.nixlore.dev>
In-Reply-To: <234104@nixpkgs.nixlore.dev>
References: <234104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234104/commits/b1089768f3dafe401ec5dce6befe2e5c217aa0d6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports leaving the value empty, which effectively disables
the code related to that client id.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit b130e618d6e657e6b1bc6a419926c3559da6fa9f)
---
 pkgs/games/prismlauncher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
index 2761ab22f907..2e7defef059d 100644
--- a/pkgs/games/prismlauncher/default.nix
+++ b/pkgs/games/prismlauncher/default.nix
@@ -11,7 +11,7 @@
 , tomlplusplus
 , ghc_filesystem
 , gamemode
-, msaClientID ? ""
+, msaClientID ? null
 , gamemodeSupport ? true
 }:
 let
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     tomlplusplus
   ] ++ lib.optional gamemodeSupport gamemode;
 
-  cmakeFlags = lib.optionals (msaClientID != "") [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
+  cmakeFlags = lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
     ++ lib.optionals (lib.versionAtLeast qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=6" ];
 
   postUnpack = ''
