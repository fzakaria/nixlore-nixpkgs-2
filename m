From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub2: add patch to support ZFS zstd compression on root
Date: Mon, 31 Jul 2023 14:24:06 +0000
Message-ID: <246363.patch.3bf44bb962da@nixpkgs.nixlore.dev>
In-Reply-To: <246363@nixpkgs.nixlore.dev>
References: <246363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246363/commits/3bf44bb962da50d3ef16771754023291ac370f3f
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 27702a6ba4a8..3705e69f02da 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -84,6 +84,12 @@ stdenv.mkDerivation rec {
     ./fix-bash-completion.patch
     ./add-hidden-menu-entries.patch
 
+    # Adds support for ZFS zstd compression on root
+    (fetchpatch {
+      url = "https://github.com/BrainSlayer/grub/commit/9227b76fb547e2402b77b0f0a132c84242aaa9bd.patch";
+      hash = "sha256-ILyJRwIlE8uj9fM2LBHNPoCm4PszjtZECTueYtikEGE=";
+    })
+
     # Revert upstream commit that breaks reading XFS filesystems
     # FIXME: remove when fixed upstream
     (fetchpatch {
