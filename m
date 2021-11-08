From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] endless-sky: use gcc-ar
Date: Mon, 08 Nov 2021 08:32:02 +0000
Message-ID: <145044.patch.c9c10cc03c39@nixpkgs.nixlore.dev>
In-Reply-To: <145044@nixpkgs.nixlore.dev>
References: <145044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145044/commits/c9c10cc03c3996f2a45c83dfe4f780be5bdd2fa6
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plain ar does not load the LTO plugin correctly, resulting in a build
failure.
---
 pkgs/games/endless-sky/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/endless-sky/default.nix b/pkgs/games/endless-sky/default.nix
index 24a6b2a65eab..63e073a4880d 100644
--- a/pkgs/games/endless-sky/default.nix
+++ b/pkgs/games/endless-sky/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     ./fixes.patch
   ];
 
+  preBuild = ''
+    export AR="${stdenv.cc.targetPrefix}gcc-ar"
+  '';
+
   enableParallelBuilding = true;
 
   buildInputs = [
