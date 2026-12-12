From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cfs-zen-tweaks: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:45:34 +0000
Message-ID: <601569.patch.ba13d966e378@nixpkgs.nixlore.dev>
In-Reply-To: <601569@nixpkgs.nixlore.dev>
References: <601569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601569/commits/ba13d966e3780f261cba1394c697ef67da6b684c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfs-zen-tweaks/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cf/cfs-zen-tweaks/package.nix b/pkgs/by-name/cf/cfs-zen-tweaks/package.nix
index 61f2c5667e35..927900585f4e 100644
--- a/pkgs/by-name/cf/cfs-zen-tweaks/package.nix
+++ b/pkgs/by-name/cf/cfs-zen-tweaks/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   makeWrapper,
   gawk,
@@ -27,8 +28,14 @@ stdenv.mkDerivation rec {
     chmod +x $out/lib/cfs-zen-tweaks/set-cfs-zen-tweaks.sh
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
+  # Shebang of set-cfs-zen-tweaks.sh
+  buildInputs = [ bashNonInteractive ];
+
   meta = {
     description = "Tweak Linux CPU scheduler for desktop responsiveness";
     homepage = "https://github.com/igo95862/cfs-zen-tweaks";
