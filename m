From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gap: add readline support
Date: Thu, 28 May 2020 14:13:02 +0000
Message-ID: <89111.patch.d689f3fe7298@nixpkgs.nixlore.dev>
In-Reply-To: <89111@nixpkgs.nixlore.dev>
References: <89111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89111/commits/d689f3fe7298cea3a922a3afc0af7f4dc3f1a8c8
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically optional but strongly recommended from upstream. Replaces
their own implementation for input parsing.
---
 pkgs/applications/science/math/gap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
index 079051cc34d4..a2432e9827c3 100644
--- a/pkgs/applications/science/math/gap/default.nix
+++ b/pkgs/applications/science/math/gap/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , fetchpatch
 , makeWrapper
+, readline
 , gmp
 # one of
 # - "minimal" (~400M):
@@ -75,6 +76,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--with-gmp=system" ];
 
   buildInputs = [
+    readline
     gmp
   ];
 
