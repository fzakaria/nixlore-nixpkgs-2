From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gt: 2021-09-30 -> 2022-05-08
Date: Thu, 07 Jul 2022 14:35:48 +0000
Message-ID: <180541.patch.6035362129b8@nixpkgs.nixlore.dev>
In-Reply-To: <180541@nixpkgs.nixlore.dev>
References: <180541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180541/commits/6035362129b85d18a98242f8a4b5b9fbc7b80a66
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gt/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/gt/default.nix b/pkgs/os-specific/linux/gt/default.nix
index a7e4c0750463..e227b6b6bc91 100644
--- a/pkgs/os-specific/linux/gt/default.nix
+++ b/pkgs/os-specific/linux/gt/default.nix
@@ -4,20 +4,23 @@
 }:
 stdenv.mkDerivation {
   pname = "gt";
-  version = "unstable-2021-09-30";
+  version = "unstable-2022-05-08";
 
   src = fetchFromGitHub {
     owner = "linux-usb-gadgets";
     repo = "gt";
-    rev = "7247547a14b2d092dc03fd83218ae65c2f7ff7d6";
-    sha256 = "1has9q2sghd5vyi25l3h2hd4d315vvpld076iwwsg01fx4d9vjmg";
+    rev = "7f9c45d98425a27444e49606ce3cf375e6164e8e";
+    sha256 = "sha256-km4U+t4Id2AZx6GpH24p2WNmvV5RVjJ14sy8tWLCQsk=";
   };
-  sourceRoot = "source";
+
+  sourceRoot = "source/source";
 
   preConfigure = ''
     cmakeFlagsArray+=("-DBASH_COMPLETION_COMPLETIONSDIR=$out/share/bash-completions/completions")
   '';
+
   nativeBuildInputs = [ cmake pkg-config asciidoc ];
+
   buildInputs = [ bash-completion libconfig libusbgx];
 
   meta = {
