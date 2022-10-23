From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcat-openbsd: 1.218-5 -> 1.219-1
Date: Sun, 23 Oct 2022 20:23:00 +0000
Message-ID: <197428.patch.e265eeebf7c0@nixpkgs.nixlore.dev>
In-Reply-To: <197428@nixpkgs.nixlore.dev>
References: <197428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197428/commits/e265eeebf7c020f7f99b645763e4dfd6cb2885f9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove unneeded hacks
---
 pkgs/tools/networking/netcat-openbsd/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/netcat-openbsd/default.nix b/pkgs/tools/networking/netcat-openbsd/default.nix
index 67d458dad1bd..7157499fe661 100644
--- a/pkgs/tools/networking/netcat-openbsd/default.nix
+++ b/pkgs/tools/networking/netcat-openbsd/default.nix
@@ -2,26 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "netcat-openbsd";
-  version = "1.218-5";
+  version = "1.219-1";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "netcat-openbsd";
     rev = "refs/tags/debian/${version}";
-    sha256 = "sha256-jEJ8x49Z1UN2qOChGp173aQuPkgl2fWwUUJgUdOv60I=";
+    sha256 = "sha256-rN8pl3Qf0T8bXGtVH22tBpGY/EcnbgGm1G8Z2patGbo=";
   };
 
   strictDeps = true;
   nativeBuildInputs = [ pkg-config installShellFiles ];
   buildInputs = [ libbsd ];
 
-  NIX_CFLAGS_COMPILE = [
-    "-I${lib.getDev libbsd}/include/libbsd"
-  ];
-
-  NIX_LDFLAGS = [ "-lbsd" ];
-
   postPatch = ''
     for file in $(cat debian/patches/series); do
       patch -p1 < debian/patches/$file
