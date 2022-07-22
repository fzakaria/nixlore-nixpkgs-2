From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotatogram-desktop: revert cmake's settings
Date: Fri, 22 Jul 2022 07:05:29 +0000
Message-ID: <182437.patch.b7bea366db9a@nixpkgs.nixlore.dev>
In-Reply-To: <182437@nixpkgs.nixlore.dev>
References: <182437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182437/commits/b7bea366db9aa04b73aabbd01c5049e861c677c9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why these breakages happened in some packages.
Origin of regression: f7414e2b3ac6
---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index a336e048d1e4..ecd2cba5fd7b 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -197,6 +197,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DTDESKTOP_API_TEST=ON"
     "-DDESKTOP_APP_QT6=OFF"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
   ];
 
   installPhase = optionalString stdenv.isDarwin ''
