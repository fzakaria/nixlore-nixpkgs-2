From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixiewps: 1.2.2 -> 1.4.2
Date: Sat, 23 Jul 2022 16:41:46 +0000
Message-ID: <182605.patch.0a36bda7fd51@nixpkgs.nixlore.dev>
In-Reply-To: <182605@nixpkgs.nixlore.dev>
References: <182605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182605/commits/0a36bda7fd51dafafa82f0b33753b693ce583d34
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pixiewps/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/pixiewps/default.nix b/pkgs/tools/networking/pixiewps/default.nix
index e1f66c931ecf..82d420755d03 100644
--- a/pkgs/tools/networking/pixiewps/default.nix
+++ b/pkgs/tools/networking/pixiewps/default.nix
@@ -2,18 +2,16 @@
 
 stdenv.mkDerivation rec {
   pname = "pixiewps";
-  version = "1.2.2";
+  version = "1.4.2";
   src = fetchFromGitHub {
     owner = "wiire-a";
     repo = "pixiewps";
     rev = "v${version}";
-    sha256 = "09znnj7p8cks7zxzklkdm4zy2qnp92vhngm9r0zfgawnl2b4r2aw";
+    sha256 = "sha256-cJ20Gp6YaSdgUXK/ckK5Yv0rGbGXuFMP5zKZG0c4oOY=";
   };
 
   preBuild = ''
-    cd src
-    substituteInPlace Makefile --replace "\$(DESTDIR)/usr" "$out"
-    substituteInPlace Makefile --replace "/local" ""
+    substituteInPlace Makefile --replace "/usr/local" "$out"
   '';
 
   meta = {
