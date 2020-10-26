From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] cinnamon.cinnamon-common: add patch for new cjs
Date: Mon, 26 Oct 2020 14:40:46 +0000
Message-ID: <101768.patch.d5d5a70cac6d@nixpkgs.nixlore.dev>
In-Reply-To: <101768@nixpkgs.nixlore.dev>
References: <101768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101768/commits/d5d5a70cac6d8d4e0360af39c2eb40c22bbaa14b
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e80ede78db728b1f5caa2089532bb20138639ec)
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 35ca865bc1b9..496f0bb3d3f6 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation rec {
       url = "https://github.com/linuxmint/cinnamon/commit/ce99760fa15c3de2e095b9a5372eeaca646fbed1.patch";
       sha256 = "0p2sbdi5w7sgblqbgisb6f8lcj1syzq5vlk0ilvwaqayxjylg8gz";
     })
+    (fetchpatch {
+      url = "https://leigh123linux.fedorapeople.org/pub/patches/new_cjs.patch";
+      sha256 = "07biv3vkbn3jzijbdrxcw73p8xz2djbsax014mlkvmryrmys0rg4";
+    })
   ];
 
   buildInputs = [
