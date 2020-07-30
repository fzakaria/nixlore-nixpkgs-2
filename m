From: "Luke Gorrie" <lukego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update pkgs/misc/spacenav/spnavcfg.nix
Date: Thu, 30 Jul 2020 13:27:19 +0000
Message-ID: <94234.patch.90386534e3d4@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/90386534e3d46044d727538c5699efe8c3b69804
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>
---
 pkgs/misc/spacenav/spnavcfg.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/spacenav/spnavcfg.nix b/pkgs/misc/spacenav/spnavcfg.nix
index 5221a9741d02..3a0606a1e28a 100644
--- a/pkgs/misc/spacenav/spnavcfg.nix
+++ b/pkgs/misc/spacenav/spnavcfg.nix
@@ -3,14 +3,14 @@
 stdenv.mkDerivation {
   pname = "spnavcfg";
   version = "0.3";
-  src = fetchurl {
-    url = "https://github.com/FreeSpacenav/spnavcfg/releases/download/spnavcfg-0.3/spnavcfg-0.3.tar.gz";
-    sha256 = "1msbxb6i01irrc5b5dvbxirwzf415y9cbdh8pz046hmx9s6hp5ac";
-  };
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xxx";
   buildInputs = [ xorg.libX11 pkg-config gtk2 ];
   preConfigure = ''
     substituteInPlace Makefile.in --replace 4775 0775
   '';
 }
 
-
