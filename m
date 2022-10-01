From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipaexfont: add pre and post install hooks
Date: Sat, 01 Oct 2022 16:30:19 +0000
Message-ID: <193933.patch.2dbf371a4577@nixpkgs.nixlore.dev>
In-Reply-To: <193933@nixpkgs.nixlore.dev>
References: <193933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193933/commits/2dbf371a4577be11374d1e86b99f09fd8b3ffdbe
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ipaexfont/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/fonts/ipaexfont/default.nix b/pkgs/data/fonts/ipaexfont/default.nix
index 9b3cec1693d9..7fc9f44470b3 100644
--- a/pkgs/data/fonts/ipaexfont/default.nix
+++ b/pkgs/data/fonts/ipaexfont/default.nix
@@ -13,7 +13,11 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     install -D -m 644 -t "$out/share/fonts/truetype" *.ttf
+
+    runHook postInstall
   '';
 
   outputHashMode = "recursive";
