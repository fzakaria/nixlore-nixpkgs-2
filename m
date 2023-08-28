From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] misc-gitology: Run preInstall/postInstall hooks
Date: Mon, 28 Aug 2023 17:32:50 +0000
Message-ID: <252010.patch.81909529585a@nixpkgs.nixlore.dev>
In-Reply-To: <252010@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010/commits/81909529585a906d6495376dc1d991a11c6a1db1
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/mi/misc-gitology/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/misc-gitology/package.nix b/pkgs/by-name/mi/misc-gitology/package.nix
index 0f13d229b2cf5..a8d633d4874fe 100644
--- a/pkgs/by-name/mi/misc-gitology/package.nix
+++ b/pkgs/by-name/mi/misc-gitology/package.nix
@@ -26,12 +26,14 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     find . \
       -type f \
       -executable \
       -maxdepth 1 \
       -exec install --target-directory=$out/bin/ {} +
+    runHook postInstall
   '';
 
   meta = with lib; {
