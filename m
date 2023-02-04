From: "Marvin Dostal" <maffinmaffinmaffinmaffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mononoki: 1.3 -> 1.5
Date: Sat, 04 Feb 2023 17:27:32 +0000
Message-ID: <214579.patch.72cfabf2222e@nixpkgs.nixlore.dev>
In-Reply-To: <214579@nixpkgs.nixlore.dev>
References: <214579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214579/commits/72cfabf2222ed982db3c24b70aec750861561f50
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mononoki/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/mononoki/default.nix b/pkgs/data/fonts/mononoki/default.nix
index 7f7c2876694f..1b9ce45a05ef 100644
--- a/pkgs/data/fonts/mononoki/default.nix
+++ b/pkgs/data/fonts/mononoki/default.nix
@@ -2,19 +2,19 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mononoki";
-  version = "1.3";
+  version = "1.5";
 
   src = fetchzip {
     url = "https://github.com/madmalik/mononoki/releases/download/${version}/mononoki.zip";
     stripRoot = false;
-    hash = "sha256-bZYBRdmbQVs4i6UzMIHwJnoLWggX4CW8ZogNFYiX/9w=";
+    hash = "sha256-H5Iu7nSrB5UGlCSjTM3SLu+IjaAffk9TCm5OoOleKvw=";
   };
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/fonts/mononoki
-    cp webfont/* $out/share/fonts/mononoki
+    cp * $out/share/fonts/mononoki
 
     runHook postInstall
   '';
