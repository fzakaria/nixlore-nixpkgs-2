From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zziplib: broaden platforms
Date: Sun, 22 Jan 2023 15:15:48 +0000
Message-ID: <212126.patch.e6c17d8808ef@nixpkgs.nixlore.dev>
In-Reply-To: <212126@nixpkgs.nixlore.dev>
References: <212126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212126/commits/e6c17d8808efec0eb8a4aa28d75a8142f00d6b4d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for FreeBSD and NetBSD.

The use of Python's platforms comes from f2b30a1bf77 ("Zziplib: Build
only where Python is supported."), from way before Nixpkgs supported
cross compilation.  (Python is a native build input.)  Now that we do
support cross compilation, we shouldn't couple the platforms of a
package to one of its native build inputs like this.
---
 pkgs/development/libraries/zziplib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zziplib/default.nix b/pkgs/development/libraries/zziplib/default.nix
index 90758db16edd..c4c20f207a41 100644
--- a/pkgs/development/libraries/zziplib/default.nix
+++ b/pkgs/development/libraries/zziplib/default.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation rec {
     '';
     license = with licenses; [ lgpl2Plus mpl11 ];
     maintainers = with maintainers; [ AndersonTorres ];
-    platforms = python3.meta.platforms;
+    platforms = platforms.unix;
   };
 }
