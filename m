From: "Luke Bentley-Fox" <git@lukebentleyfox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powertop: strip hcitool FSH path
Date: Sat, 17 Oct 2020 22:04:41 +0000
Message-ID: <100891.patch.41e9a5305bd8@nixpkgs.nixlore.dev>
In-Reply-To: <100891@nixpkgs.nixlore.dev>
References: <100891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100891/commits/41e9a5305bd805ba227377d1b572c1ac30211c0b
X-GitHub-Login: lukebfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #99492
---
 pkgs/os-specific/linux/powertop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/powertop/default.nix b/pkgs/os-specific/linux/powertop/default.nix
index 4bf318d743ea..22e70fc0b658 100644
--- a/pkgs/os-specific/linux/powertop/default.nix
+++ b/pkgs/os-specific/linux/powertop/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace src/main.cpp --replace "/sbin/modprobe" "modprobe"
     substituteInPlace src/calibrate/calibrate.cpp --replace "/usr/bin/xset" "xset"
+    substituteInPlace src/tuning/bluetooth.cpp --replace "/usr/bin/hcitool" "hcitool"
   '';
 
   meta = with stdenv.lib; {
