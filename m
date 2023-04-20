From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptsd: 1.1.1 -> 1.2.0
Date: Thu, 20 Apr 2023 00:40:45 +0000
Message-ID: <227172.patch.bbf43798b904@nixpkgs.nixlore.dev>
In-Reply-To: <227172@nixpkgs.nixlore.dev>
References: <227172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227172/commits/bbf43798b904cc963f4515f86a32d20caa124c24
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linux-surface/iptsd/compare/v1.1.1...v1.2.0

Changelog: https://github.com/linux-surface/iptsd/releases/tag/v1.2.0
---
 pkgs/applications/misc/iptsd/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/iptsd/default.nix b/pkgs/applications/misc/iptsd/default.nix
index e117313861f5..1cd2da0099c4 100644
--- a/pkgs/applications/misc/iptsd/default.nix
+++ b/pkgs/applications/misc/iptsd/default.nix
@@ -6,6 +6,8 @@
 , ninja
 , pkg-config
 , cli11
+, eigen
+, fmt
 , hidrd
 , inih
 , microsoft_gsl
@@ -15,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "iptsd";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "linux-surface";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-IwvoqmqJTM6xtEp7AzLgT4dZgRsmXYmu6Zivx3oSm+Q=";
+    hash = "sha256-8RE93pIg5fVAYOOq8zHlWy0uTxep7hrJlowPu48beTs=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +37,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     cli11
+    eigen
+    fmt
     hidrd
     inih
     microsoft_gsl
@@ -47,7 +51,7 @@ stdenv.mkDerivation rec {
     substituteInPlace etc/meson.build \
       --replace "install_dir: unitdir" "install_dir: '$out/etc/systemd/system'" \
       --replace "install_dir: rulesdir" "install_dir: '$out/etc/udev/rules.d'"
-    substituteInPlace etc/udev/50-ipts.rules \
+    substituteInPlace etc/udev/50-iptsd.rules.in \
       --replace "/bin/systemd-escape" "${systemd}/bin/systemd-escape"
   '';
 
