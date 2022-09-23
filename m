From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] direnv: Also install to /share/direnv/lib/nix-direnv.sh
Date: Fri, 23 Sep 2022 20:42:58 +0000
Message-ID: <192667.patch.7b4b779ead7e@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667/commits/7b4b779ead7eadcc1973d7b8dfa872b46e7decbc
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows setting DIRENV_CONFIG to (nix-profile)/share/direnv and have
it find the nix-direnv script, while also allowing other direnv
integrations to coexist.

Old path kept for backwards compat.
---
 pkgs/tools/misc/nix-direnv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
index e4e34d1fb6ea..132e0787d2c8 100644
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ b/pkgs/tools/misc/nix-direnv/default.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
+
+    # Allows NixOS to set DIRENV_CONFIG to /run/current-system/sw/share/direnv and have direnv load this
+    install -m500 -D direnvrc $out/share/direnv/lib/nix-direnv.sh
     runHook postInstall
   '';
 
