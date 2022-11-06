From: "fly" <merspieler@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add wrapGAppsHook to lifeograph to fix issue with being unable to decrypt diaries when launched from dmenu
Date: Sun, 06 Nov 2022 19:29:52 +0000
Message-ID: <199887.patch.63136264aa41@nixpkgs.nixlore.dev>
In-Reply-To: <199887@nixpkgs.nixlore.dev>
References: <199887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199887/commits/63136264aa4198ee15ffa1fe63601624f0fa59f6
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: fly <merspieler@airmail.cc>
---
 pkgs/applications/editors/lifeograph/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/lifeograph/default.nix b/pkgs/applications/editors/lifeograph/default.nix
index 0a999bf993f6..895a9e11d5e8 100644
--- a/pkgs/applications/editors/lifeograph/default.nix
+++ b/pkgs/applications/editors/lifeograph/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchgit, pkg-config, meson, ninja
+{ stdenv, lib, fetchgit, pkg-config, meson, ninja, wrapGAppsHook
 , enchant, gtkmm3, libchamplain, libgcrypt, shared-mime-info }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     shared-mime-info # for update-mime-database
+    wrapGAppsHook
   ];
 
   buildInputs = [
