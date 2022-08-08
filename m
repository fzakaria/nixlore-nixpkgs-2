From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ryujinx: Add ffmpeg to runtimeDeps
Date: Mon, 08 Aug 2022 01:07:34 +0000
Message-ID: <185617.patch.9e690f486bef@nixpkgs.nixlore.dev>
In-Reply-To: <185617@nixpkgs.nixlore.dev>
References: <185617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185617/commits/9e690f486befe15acf42d595623474a49d91f079
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ryujinx has stopped depending on the ffmpeg executable.

https://github.com/Ryujinx/Ryujinx/commit/c5bddfeab8a905ce6c306ffafb079d8550f0b027
---
 pkgs/applications/emulators/ryujinx/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
index 98f7f902d7f8..8d77e00e8201 100644
--- a/pkgs/applications/emulators/ryujinx/default.nix
+++ b/pkgs/applications/emulators/ryujinx/default.nix
@@ -55,10 +55,7 @@ buildDotnetModule rec {
     sndio
     pulseaudio
     vulkan-loader
-  ];
-
-  makeWrapperArgs = [
-    "--suffix PATH : ${lib.getBin ffmpeg}"
+    ffmpeg
   ];
 
   patches = [
