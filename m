From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] helm: replace /usr/share reference with $out/share
Date: Thu, 09 Sep 2021 01:17:34 +0000
Message-ID: <137146.patch.e029c7295f6e@nixpkgs.nixlore.dev>
In-Reply-To: <137146@nixpkgs.nixlore.dev>
References: <137146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137146/commits/e029c7295f6ef9dfa04ad91cd6be9f9af765091c
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with the stock path helm will always determine that it is not installed
properly and thus refuse to save/load settings, preset and builtin presets.
---
 pkgs/applications/audio/helm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
index 86497e090f43..6ffaf9feef74 100644
--- a/pkgs/applications/audio/helm/default.nix
+++ b/pkgs/applications/audio/helm/default.nix
@@ -41,6 +41,7 @@
 
   prePatch = ''
     sed -i 's|usr/||g' Makefile
+    sed -i "s|/usr/share/|$out/share/|" src/common/load_save.cpp
   '';
 
   buildPhase = ''
