From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prismlauncher: add flite for TTS support
Date: Thu, 17 Aug 2023 17:05:20 +0000
Message-ID: <249776.patch.1278c66ed885@nixpkgs.nixlore.dev>
In-Reply-To: <249776@nixpkgs.nixlore.dev>
References: <249776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249776/commits/1278c66ed885f453b593c3b0cfa4815183a23c5c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit bcce530bf5d5b1c6a45bf1ebfcea67e1347131a7)
---
 pkgs/games/prismlauncher/wrapper.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index 63604ea1ff5a..274547a59f26 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -14,9 +14,11 @@
 , jdk8
 , jdk17
 , gamemode
+, flite
 
 , msaClientID ? null
 , gamemodeSupport ? stdenv.isLinux
+, textToSpeechSupport ? stdenv.isLinux
 , jdks ? [ jdk17 jdk8 ]
 , additionalLibs ? [ ]
 }:
@@ -61,6 +63,7 @@ symlinkJoin {
         stdenv.cc.cc.lib
       ]
       ++ lib.optional gamemodeSupport gamemode.lib
+      ++ lib.optional textToSpeechSupport flite
       ++ additionalLibs;
 
     in
