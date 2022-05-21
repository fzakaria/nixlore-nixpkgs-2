From: "gekoke" <gekoke@lazycantina.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] icomoon-feather-ttf: init at 1.0
Date: Sat, 21 May 2022 18:25:29 +0000
Message-ID: <173917.patch.cfd04737ccb8@nixpkgs.nixlore.dev>
In-Reply-To: <173917@nixpkgs.nixlore.dev>
References: <173917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173917/commits/cfd04737ccb8c9d5ed2ed1f903fa7dff29b21f76
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides an icon font which includes
Feather icons (https://github.com/feathericons/feather) - compiled
using IcoMoon.

The motivation for this is that various Polybar themes include icons
from this font in their configs
(see https://github.com/adi1090x/polybar-themes).
---
 .../fonts/icomoon-feather-ttf/default.nix     | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/data/fonts/icomoon-feather-ttf/default.nix

diff --git a/pkgs/data/fonts/icomoon-feather-ttf/default.nix b/pkgs/data/fonts/icomoon-feather-ttf/default.nix
new file mode 100644
index 000000000000..369586d0e601
--- /dev/null
+++ b/pkgs/data/fonts/icomoon-feather-ttf/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "icomoon-feather-ttf";
+  version = "1.0";
+
+  src = fetchurl {
+    url = "https://github.com/adi1090x/polybar-themes/blob/master/fonts/feather.ttf?raw=true";
+    sha256 = "90ac8162af2bebe68bfef2d62e056a8131633d6cc685876ab0c8264213810158";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -m 644 -D ${src} $out/share/fonts/truetype/icomoon-feather.ttf
+  '';
+
+  meta = with lib; {
+    description = "Icomoon feather font";
+    homepage = "https://github.com/feathericons/feather";
+    license = [ licenses.mit ];
+    maintainers = with maintainers; [ gekoke ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 037f50795209..7cf56f071772 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24362,6 +24362,8 @@ with pkgs;
 
   ibm-plex = callPackage ../data/fonts/ibm-plex { };
 
+  icomoon-feather-ttf = callPackage ../data/fonts/icomoon-feather-ttf { };
+
   iconpack-jade = callPackage ../data/icons/iconpack-jade { };
 
   iconpack-obsidian = callPackage ../data/icons/iconpack-obsidian { };
