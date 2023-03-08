From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archi: fixed gtk errors
Date: Wed, 08 Mar 2023 01:16:47 +0000
Message-ID: <220080.patch.aecc3a5fe18b@nixpkgs.nixlore.dev>
In-Reply-To: <220080@nixpkgs.nixlore.dev>
References: <220080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220080/commits/aecc3a5fe18bc791be3e25d9eb4eb0494505464a
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Errors were triggered when opening:
Manage Templates->Add Template

This fixes the errors:
GLib-GIO-ERROR**: No GSettings schemas are installed on the system
GLib-GIO-ERROR **: 21:48:41.547: Settings schema 'org.gtk.Settings.FileChooser' is not installed
---
 pkgs/tools/misc/archi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index 562faa171c50..c9a647d000a0 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -6,6 +6,7 @@
 , jdk
 , libsecret
 , webkitgtk
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
+    wrapGAppsHook
   ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
   installPhase =
