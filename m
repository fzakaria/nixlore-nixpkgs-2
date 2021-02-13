From: "Erik Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zsjed: fix invalid $out interpolation
Date: Sat, 13 Feb 2021 02:18:24 +0000
Message-ID: <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
In-Reply-To: <112959@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959/commits/5c7ce3a679795ca95f0c328d1fa922bc07af64b4
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zsjed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
index 843427701e04..b8f0b638e1a4 100644
--- a/pkgs/tools/misc/zsjed/default.nix
+++ b/pkgs/tools/misc/zsjed/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  installFlags = "DESTDIR=$out";
+  installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
   # zsjed-mkls uses: sort find awk
   postInstall = ''
