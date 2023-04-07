From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fuse-7z-ng: link to <https://github.com/kedazo/fuse-7z-ng/pull/8>
Date: Fri, 07 Apr 2023 16:24:43 +0000
Message-ID: <225180.patch.e9cb831ee1bd@nixpkgs.nixlore.dev>
In-Reply-To: <225180@nixpkgs.nixlore.dev>
References: <225180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225180/commits/e9cb831ee1bd1cb76281cff739da265b7c597ab6
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch file added in the last commit was based on this linked PR
(authored by me).
---
 pkgs/tools/filesystems/fuse-7z-ng/default.nix                    | 1 +
 .../tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/fuse-7z-ng/default.nix b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
index e7749f63a99e..f5d9b4191e3f 100644
--- a/pkgs/tools/filesystems/fuse-7z-ng/default.nix
+++ b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
     ./no-pthread.patch
     # Zero-initialize unset fields of `struct fuse_operations` so that
     # garbage values don't cause segfault.
+    # <https://github.com/kedazo/fuse-7z-ng/pull/8>
     ./zero-init-fuse-operations.patch
   ];
 
diff --git a/pkgs/tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch b/pkgs/tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch
index c2d50308f248..35acdaa04542 100644
--- a/pkgs/tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch
+++ b/pkgs/tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch
@@ -1,4 +1,5 @@
 Zero-initialize unset fields of `struct fuse_operations`.
+<https://github.com/kedazo/fuse-7z-ng/pull/8>
 --- a/src/main.cpp
 +++ b/src/main.cpp
 @@ -195,7 +195,7 @@ main (int argc, char **argv)
