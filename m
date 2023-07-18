From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfred,batctl: don't override PKG_CONFIG
Date: Tue, 18 Jul 2023 06:02:40 +0000
Message-ID: <244116.patch.c891876e1247@nixpkgs.nixlore.dev>
In-Reply-To: <244116@nixpkgs.nixlore.dev>
References: <244116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244116/commits/c891876e1247d03eef7b8865f9ef77064362633d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was added in 2016 but not necessary anymore

to fix cross compilation

(cherry picked from commit 7e3053b534472be706b516403b75112815a50847)
---
 pkgs/os-specific/linux/batman-adv/alfred.nix | 2 +-
 pkgs/os-specific/linux/batman-adv/batctl.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/batman-adv/alfred.nix b/pkgs/os-specific/linux/batman-adv/alfred.nix
index 96040f2828cf..ae7d784591d2 100644
--- a/pkgs/os-specific/linux/batman-adv/alfred.nix
+++ b/pkgs/os-specific/linux/batman-adv/alfred.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gpsd libcap libnl ];
 
   preBuild = ''
-    makeFlags="PREFIX=$out PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
+    makeFlags="PREFIX=$out"
   '';
 
   meta = {
diff --git a/pkgs/os-specific/linux/batman-adv/batctl.nix b/pkgs/os-specific/linux/batman-adv/batctl.nix
index 079624c10ad6..b01f48a242a6 100644
--- a/pkgs/os-specific/linux/batman-adv/batctl.nix
+++ b/pkgs/os-specific/linux/batman-adv/batctl.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libnl ];
 
   preBuild = ''
-    makeFlags="PREFIX=$out PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
+    makeFlags="PREFIX=$out"
   '';
 
   meta = {
