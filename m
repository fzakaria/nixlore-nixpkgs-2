From: "Haz" <hyphens@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitmask-vpn: fix the desktop entry path
Date: Sat, 16 Apr 2022 11:15:46 +0000
Message-ID: <168904.patch.e9eaac23e57c@nixpkgs.nixlore.dev>
In-Reply-To: <168904@nixpkgs.nixlore.dev>
References: <168904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168904/commits/e9eaac23e57c6d646c9cebd689ec074eb098a423
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bitmask-vpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
index 8b4c235e3421..455d0ae1069e 100644
--- a/pkgs/tools/networking/bitmask-vpn/default.nix
+++ b/pkgs/tools/networking/bitmask-vpn/default.nix
@@ -78,8 +78,8 @@ buildGoModule rec {
     substituteInPlace providers/vendor.conf \
       --replace "provider = riseup" "provider = ${provider}"
 
-    substituteInPlace $out/share/applications/${provider}-vpn.desktop \
-      --replace icon ${provider}-vpn
+    substituteInPlace branding/templates/debian/app.desktop-template \
+      --replace "Icon=icon" "Icon=${provider}-vpn"
 
     patchShebangs gui/build.sh
     wrapPythonProgramsIn branding/scripts
