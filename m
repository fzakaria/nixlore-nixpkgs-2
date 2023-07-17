From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfred,batctl: fix cross compilation
Date: Mon, 17 Jul 2023 22:02:27 +0000
Message-ID: <244065.patch.80d40d594a4d@nixpkgs.nixlore.dev>
In-Reply-To: <244065@nixpkgs.nixlore.dev>
References: <244065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244065/commits/80d40d594a4d4736e2077ddd1da13f4a29f1c575
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't override PKG_CONFIG

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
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
