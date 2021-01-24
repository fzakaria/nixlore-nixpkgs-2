From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.play: update to 0.36-1
Date: Sun, 24 Jan 2021 01:58:06 +0000
Message-ID: <110650.patch.ba791322a60d@nixpkgs.nixlore.dev>
In-Reply-To: <110650@nixpkgs.nixlore.dev>
References: <110650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110650/commits/ba791322a60d6982f0d112ebe82c717fab010995
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the GCC10 issue.

Fixes #108988
---
 pkgs/misc/emulators/retroarch/cores.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index c1b60ad63b2f..e4962da78e93 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -815,10 +815,13 @@ in with lib.licenses;
 
   play = mkLibRetroCore {
     core = "play";
-    src = fetchRetro {
-      repo = "play-";
-      rev = "884ae3b96c631f235cd18b2643d1f318fa6951fb";
-      sha256 = "0m9pk20jh4y02visgzfw64bpbw93bzs15x3a3bnd19yivm34dbfc";
+    version = "0.36";
+    src = fetchFromGitHub {
+      owner = "jpd002";
+      repo = "Play-";
+      rev = "0.36-1";
+      sha256 = "0rg86jr9lwfc8w28gcl18wshz6rlkglczl6k84i87w1xhzhy0gx7";
+      fetchSubmodules = true;
     };
     description = "Port of Play! to libretro";
     license = bsd2;
