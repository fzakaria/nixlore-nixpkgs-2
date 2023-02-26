From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molly-guard: Reduce closure size by stripping unneeded dependeicies
Date: Sun, 26 Feb 2023 09:32:18 +0000
Message-ID: <218408.patch.c51b7157ed54@nixpkgs.nixlore.dev>
In-Reply-To: <218408@nixpkgs.nixlore.dev>
References: <218408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218408/commits/c51b7157ed54331bcc5d6f455b7d598908a7b713
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f165ce37c0dde1c89b09bcf09406bbb975889aad)
---
 pkgs/os-specific/linux/molly-guard/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/molly-guard/default.nix b/pkgs/os-specific/linux/molly-guard/default.nix
index de396e4f5c76..1100751f451e 100644
--- a/pkgs/os-specific/linux/molly-guard/default.nix
+++ b/pkgs/os-specific/linux/molly-guard/default.nix
@@ -11,10 +11,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ dpkg ];
 
-  sourceRoot = ".";
-
   unpackCmd = ''
-    dpkg-deb -x "$src" .
+    dpkg-deb -x "$src" source
   '';
 
   installPhase = ''
