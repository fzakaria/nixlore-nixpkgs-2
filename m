From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11.persistenced: fix build
Date: Sun, 18 Oct 2020 15:38:41 +0000
Message-ID: <100991.patch.8fe82b92cd3e@nixpkgs.nixlore.dev>
In-Reply-To: <100991@nixpkgs.nixlore.dev>
References: <100991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100991/commits/8fe82b92cd3e7fc4e2e5e254cca649548d719bf1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index ff2792ac315d..d528512a4509 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -1,6 +1,6 @@
 nvidia_x11: sha256:
 
-{ stdenv, fetchFromGitHub, m4 }:
+{ stdenv, fetchFromGitHub, m4, pkg-config, libtirpc }:
 
 stdenv.mkDerivation rec {
   pname = "nvidia-persistenced";
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ m4 ];
+  nativeBuildInputs = [ m4 pkg-config ];
+
+  buildInputs = [ libtirpc ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
