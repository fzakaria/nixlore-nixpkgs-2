From: "Jon" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "linuxPackages.nvidia_x11.persistenced: fix build"
Date: Sun, 18 Oct 2020 18:32:50 +0000
Message-ID: <101017.patch.76a870c9272e@nixpkgs.nixlore.dev>
In-Reply-To: <101017@nixpkgs.nixlore.dev>
References: <101017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101017/commits/76a870c9272e988d66e112a093b2e65c7edd51bf
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f98219c519d08d10470b031855fb616d95e95d6c.
---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index d528512a4509..ff2792ac315d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -1,6 +1,6 @@
 nvidia_x11: sha256:
 
-{ stdenv, fetchFromGitHub, m4, pkg-config, libtirpc }:
+{ stdenv, fetchFromGitHub, m4 }:
 
 stdenv.mkDerivation rec {
   pname = "nvidia-persistenced";
@@ -13,9 +13,7 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ m4 pkg-config ];
-
-  buildInputs = [ libtirpc ];
+  nativeBuildInputs = [ m4 ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
