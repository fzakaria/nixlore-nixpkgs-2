From: "Anatolii Prylutskyi" <anpryl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dragon-drop: remove duplicate package
Date: Sun, 27 Mar 2022 10:33:01 +0000
Message-ID: <165932.patch.99984987a8c5@nixpkgs.nixlore.dev>
In-Reply-To: <165932@nixpkgs.nixlore.dev>
References: <165932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165932/commits/99984987a8c570a0beb26400efe3c7ed2628edc0
X-GitHub-Login: anpryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing package because it is duplicate package of "xdragon".
---
 pkgs/tools/X11/dragon-drop/default.nix | 28 --------------------------
 pkgs/top-level/all-packages.nix        |  4 +---
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/tools/X11/dragon-drop/default.nix

diff --git a/pkgs/tools/X11/dragon-drop/default.nix b/pkgs/tools/X11/dragon-drop/default.nix
deleted file mode 100644
index adf43ae8c08d..000000000000
--- a/pkgs/tools/X11/dragon-drop/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, gtk, pkg-config, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "dragon-drop";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "mwh";
-    repo = "dragon";
-    rev = "v${version}";
-    sha256 = "0fgzz39007fdjwq72scp0qygp2v3zc5f1xkm0sxaa8zxm25g1bra";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk ];
-
-  installPhase = ''
-    install -D dragon -t $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Simple drag-and-drop source/sink for X";
-    homepage = "https://github.com/mwh/dragon";
-    maintainers = with maintainers; [ jb55 markus1189 ];
-    license = licenses.gpl3;
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69e0f05c77ba..b29994d3a579 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2982,9 +2982,7 @@ with pkgs;
 
   dpic = callPackage ../tools/graphics/dpic { };
 
-  dragon-drop = callPackage ../tools/X11/dragon-drop {
-    gtk = gtk3;
-  };
+  dragon-drop = throw "'dragon-drop' has been renamed to/replaced by 'xdragon'"; # Converted to throw 2022-03-27;
 
   dstp = callPackage ../development/tools/dstp { };
 
