From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wheelwizard: drop runtimeDeps provided by Avalonia.Wayland
Date: Sat, 12 Dec 2026 20:34:37 +0000
Message-ID: <601531.patch.c0818affdeec@nixpkgs.nixlore.dev>
In-Reply-To: <601531@nixpkgs.nixlore.dev>
References: <601531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601531/commits/c0818affdeec7ed0aa7216bd00750adf98e3fd3c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/wheelwizard/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index d894320bc850..c7bb8c14e7cf 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -5,10 +5,6 @@
   dotnetCorePackages,
   fetchFromGitHub,
   makeWrapper,
-  # Runtime dependencies
-  libglvnd,
-  libxkbcommon,
-  wayland,
   # passthru
   nix-update-script,
 }:
@@ -37,12 +33,6 @@ buildDotnetModule (finalAttrs: {
     desktop-file-utils
   ];
 
-  runtimeDeps = [
-    libglvnd
-    libxkbcommon
-    wayland
-  ];
-
   installPhase = ''
     runHook preInstall
 
