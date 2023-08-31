From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gretl: use `finalAttrs` pattern
Date: Thu, 31 Aug 2023 22:00:36 +0000
Message-ID: <252643.patch.0346e4c01db8@nixpkgs.nixlore.dev>
In-Reply-To: <252643@nixpkgs.nixlore.dev>
References: <252643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252643/commits/0346e4c01db85f93c1f242757cd3d59fc477d014
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/gretl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/gretl/default.nix b/pkgs/applications/science/math/gretl/default.nix
index 16a4d71e051fb..e5363d4ec577a 100644
--- a/pkgs/applications/science/math/gretl/default.nix
+++ b/pkgs/applications/science/math/gretl/default.nix
@@ -16,12 +16,12 @@
 , pkg-config
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gretl";
   version = "2023b";
 
   src = fetchurl {
-    url = "mirror://sourceforge/gretl/${pname}-${version}.tar.xz";
+    url = "mirror://sourceforge/gretl/gretl-${finalAttrs.version}.tar.xz";
     hash = "sha256-Hf025JjFxde43TN/1m9PeA1uHqxKTZMI8+1qf3XJLGs=";
   };
 
@@ -61,4 +61,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ dmrauh ];
     platforms = lib.platforms.all;
   };
-}
+})
