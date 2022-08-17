From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-fhs-userenv-bubblewrap: fix eval
Date: Wed, 17 Aug 2022 19:37:13 +0000
Message-ID: <187161.patch.59888d221877@nixpkgs.nixlore.dev>
In-Reply-To: <187161@nixpkgs.nixlore.dev>
References: <187161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187161/commits/59888d2218772b7bfde2929be29e586de418beb5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
index ddd97704b859..7ebcba73708c 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
@@ -22,7 +22,7 @@
 # /lib will link to /lib32
 
 let
-  inherit (stdenv) is64Bit;
+  inherit (stdenv) is64bit;
 
   # use of glibc_multi is only supported on x86_64-linux
   isMultiBuild  = multiPkgs != null && stdenv.isx86_64 && stdenv.isLinux;
@@ -141,7 +141,7 @@ let
   setupLibDirsTarget = ''
     # link content of targetPaths
     cp -rsHf ${staticUsrProfileTarget}/lib lib
-    ln -s lib lib${if is64Bit then "64" else "32"}
+    ln -s lib lib${if is64bit then "64" else "32"}
   '';
 
   # setup /lib, /lib32 and /lib64
