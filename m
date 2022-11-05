From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] cmake: check for `$ENV{NIX_CC}` with quotes
Date: Sat, 05 Nov 2022 16:36:01 +0000
Message-ID: <199725.patch.7a9d47dea695@nixpkgs.nixlore.dev>
In-Reply-To: <199725@nixpkgs.nixlore.dev>
References: <199725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199725/commits/7a9d47dea69555e7e3e7fd45895bd4f35be8e53d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #194929
---
 .../tools/build-managers/cmake/001-search-path.diff         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/001-search-path.diff b/pkgs/development/tools/build-managers/cmake/001-search-path.diff
index 0fd8e381186c..8f62da333f0e 100644
--- a/pkgs/development/tools/build-managers/cmake/001-search-path.diff
+++ b/pkgs/development/tools/build-managers/cmake/001-search-path.diff
@@ -23,9 +23,9 @@ index b9381c3d7d..5e944640b5 100644
  
  # List common include file locations not under the common prefixes.
 +if(DEFINED ENV{NIX_CC})
-+  if(IS_DIRECTORY $ENV{NIX_CC}
-+    AND EXISTS $ENV{NIX_CC}/nix-support/orig-libc
-+    AND EXISTS $ENV{NIX_CC}/nix-support/orig-libc-dev)
++  if(IS_DIRECTORY "$ENV{NIX_CC}"
++    AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc"
++    AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc-dev")
 +    file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc" _nix_cmake_libc)
 +    file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc-dev" _nix_cmake_libc_dev)
 +  else()
