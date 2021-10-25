From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/whalebird/default.nix
Date: Mon, 25 Oct 2021 19:35:57 +0000
Message-ID: <142885.patch.7debd6df3a80@nixpkgs.nixlore.dev>
In-Reply-To: <142885@nixpkgs.nixlore.dev>
References: <142885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142885/commits/7debd6df3a80e958a9cea521788f9e113c9651c7
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/whalebird/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
index d8f90480d68b..0809f835668a 100644
--- a/pkgs/applications/misc/whalebird/default.nix
+++ b/pkgs/applications/misc/whalebird/default.nix
@@ -45,8 +45,7 @@ stdenv.mkDerivation rec {
 
     substituteInPlace $out/share/applications/whalebird.desktop \
       --replace '/opt/Whalebird' $out/bin
-    makeWrapper ${electron}/bin/electron \
-      $out/bin/whalebird \
+    makeWrapper ${electron}/bin/electron $out/bin/whalebird \
       --add-flags $out/opt/Whalebird/resources/app.asar
 
     runHook postInstall
