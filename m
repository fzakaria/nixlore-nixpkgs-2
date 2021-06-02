From: "IvarWithoutBones" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafetch: unstable-2021-05-13 -> unstable-2021-06-01
Date: Wed, 02 Jun 2021 10:00:18 +0000
Message-ID: <125356.patch.f22183002c78@nixpkgs.nixlore.dev>
In-Reply-To: <125356@nixpkgs.nixlore.dev>
References: <125356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125356/commits/f22183002c78847180a5953b59849e712a74f6b7
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yafetch/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/yafetch/default.nix b/pkgs/tools/misc/yafetch/default.nix
index cfdc0219eef2..c3bea1d9e8c5 100644
--- a/pkgs/tools/misc/yafetch/default.nix
+++ b/pkgs/tools/misc/yafetch/default.nix
@@ -2,22 +2,23 @@
 
 stdenv.mkDerivation rec {
   pname = "yafetch";
-  version = "unstable-2021-05-13";
+  version = "unstable-2021-06-01";
 
   src = fetchFromGitLab {
     owner = "cyberkitty";
     repo = pname;
-    rev = "627465e6bf0192a9bc10f9c9385cde544766486f";
-    sha256 = "1r8jnzfyjs5ardq697crwysclfm3k8aiqvfbsyhsl251a08yls5c";
+    rev = "d9bbc1e4abca87028f898473c9a265161af3c287";
+    sha256 = "0hyb5k7drnm9li720z1fdvz7b15xgf7n6yajnz1j98day3k88bqk";
   };
 
   # Use the provided NixOS logo automatically
   prePatch = ''
-    echo "#include \"ascii/nixos.h\"" > config.h
+    substituteInPlace ./config.h --replace \
+      "#include \"ascii/tux.h\"" "#include \"ascii/nixos.h\""
   '';
 
   # Fixes installation path
-  DESTDIR = placeholder "out";
+  PREFIX = placeholder "out";
 
   meta = with lib; {
     homepage = "https://gitlab.com/cyberkitty/yafetch";
