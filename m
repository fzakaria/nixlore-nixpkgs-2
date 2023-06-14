From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxdvdrip: 1.76 -> 1.77
Date: Wed, 14 Jun 2023 08:35:02 +0000
Message-ID: <237707.patch.6bdabf8a8ba4@nixpkgs.nixlore.dev>
In-Reply-To: <237707@nixpkgs.nixlore.dev>
References: <237707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237707/commits/6bdabf8a8ba4572b43a68bd1d2c9f2a21af9a95d
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lxdvdrip/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/lxdvdrip/default.nix b/pkgs/applications/video/lxdvdrip/default.nix
index a374d7b9b328..6b9c8ef2fd14 100644
--- a/pkgs/applications/video/lxdvdrip/default.nix
+++ b/pkgs/applications/video/lxdvdrip/default.nix
@@ -2,16 +2,16 @@
 
 stdenv.mkDerivation rec {
   pname = "lxdvdrip";
-  version = "1.76";
+  version = "1.77";
 
   src = fetchurl {
     url = "mirror://sourceforge/lxdvdrip/lxdvdrip-${version}.tgz";
-    sha256 = "0vgslc7dapfrbgslnaicc8bggdccyrvcgjv1dwi19qswhh7jkzj6";
+    hash = "sha256-OzHrscftsCmJvSw7bb/Z2WDP322VCuQDY58dW2OqxB8=";
   };
 
-  prePatch = ''
+  postPatch = ''
     sed -i -e s,/usr/local,$out, -e s,/etc,$out/etc,g Makefile
-    sed -i -e s,/usr/local,$out, buffer/Makefile
+    sed -i -e s,/usr/local,$out, mbuffer/Makefile
     makeFlags="$makeFlags PREFIX=$out"
   '';
 
