From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcb: mark as glibc-only
Date: Wed, 11 Jan 2023 21:20:43 +0000
Message-ID: <210259.patch.df5b60f945f6@nixpkgs.nixlore.dev>
In-Reply-To: <210259@nixpkgs.nixlore.dev>
References: <210259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210259/commits/df5b60f945f6f43f0a24a12b7527e8453d8d88a2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

musl and UClibc, the other Linux libcs supported in Nixpkgs, don't
have NSS, so tcb can't be built for them.
---
 pkgs/tools/security/tcb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
index b49f7767dcbd..6a1f5b5eb5f2 100644
--- a/pkgs/tools/security/tcb/default.nix
+++ b/pkgs/tools/security/tcb/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.openwall.com/tcb/";
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = systems.inspect.patterns.isGnu;
     maintainers = with maintainers; [ izorkin ];
   };
 }
