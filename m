From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use `find` to perform batch `install` invocations
Date: Tue, 26 Jul 2022 13:51:01 +0000
Message-ID: <182974.patch.aadf0b4f0373@nixpkgs.nixlore.dev>
In-Reply-To: <182974@nixpkgs.nixlore.dev>
References: <182974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182974/commits/aadf0b4f03730127dce36dea1f45d90e78774105
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/ps3iso-utils/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/games/ps3iso-utils/default.nix b/pkgs/tools/games/ps3iso-utils/default.nix
index c7f4dde57b31..f5d2ebc628b4 100644
--- a/pkgs/tools/games/ps3iso-utils/default.nix
+++ b/pkgs/tools/games/ps3iso-utils/default.nix
@@ -24,10 +24,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    install -m 0755 extractps3iso/extractps3iso $out/bin
-    install -m 0755 makeps3iso/makeps3iso $out/bin
-    install -m 0755 patchps3iso/patchps3iso $out/bin
-    install -m 0755 splitps3iso/splitps3iso $out/bin
+    find -name "*ps3iso" -type f -exec install -Dm 755 \{} $out/bin \;
   '';
 
 
