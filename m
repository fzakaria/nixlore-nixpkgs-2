From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] baresip: modernize
Date: Sun, 13 Dec 2026 12:56:56 +0000
Message-ID: <601841.patch.4628d7b83eec@nixpkgs.nixlore.dev>
In-Reply-To: <601841@nixpkgs.nixlore.dev>
References: <601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601841/commits/4628d7b83eec9fcb0bd5ee32cc6f2239e3b280cd
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ieb27be30f0ebc55e3dd3db0962a26b8b6a6a6964
---
 pkgs/by-name/ba/baresip/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 42a7af94f1ea..a6c6764053ea 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -34,10 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.13.0";
   pname = "baresip";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "baresip";
     repo = "baresip";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cwNlErJjG0XlvRHQ6v14/tttjBfsbS+iR0NxFKIlQhc=";
   };
 
@@ -57,13 +60,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-  ];
+  ]
+  ++ lib.optional dbusSupport glib; # gdbus-codegen
   buildInputs = [
     SDL2
     alsa-lib
     cairo
     celt
     ffmpeg
+    glib
     gsm
     gtk3
     libre
