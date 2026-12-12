From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkd3d-proton: build the DLLs on Hydra
Date: Sat, 12 Dec 2026 19:45:31 +0000
Message-ID: <601500.patch.52bb61cec2a7@nixpkgs.nixlore.dev>
In-Reply-To: <601500@nixpkgs.nixlore.dev>
References: <601500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601500/commits/52bb61cec2a790ad9ba10981ec682ab2103e9baf
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added the "vkd3d-proton.dll" in order to allow the user to easily
install them. However Hydra does not consider passthrus in it's build
pipeline. The effect is the user has to download ~1GiB of
cross-compiling tools and has to build it herself.

The intended effect is that Hydra builds it and send the build result up
to the binary cache.

AI disclosure: I have discussed the problem in OpenCode with the LLM
"Deepseek V4.1 Flash Free". The code changes are performed manually.
---
 pkgs/by-name/vk/vkd3d-proton/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
index 2fe778efb1c2..83c5f2c40e91 100644
--- a/pkgs/by-name/vk/vkd3d-proton/package.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -14,6 +14,8 @@ let
 
   mingw64 = pkgsCross.mingw-ucrt-x86_64;
 
+  dll-build = mkVkd3dProton mingw64.stdenv;
+
   mkVkd3dProton =
     stdenv':
     let
@@ -32,7 +34,10 @@ let
         meson
         ninja
         wine
-      ];
+      ]
+      # The dll-build is not used to build the Linux library. This is added, so
+      # that Hydra builds and caches it.
+      ++ lib.optionals (!isWindows) [ dll-build ];
 
       buildInputs = lib.optionals isWindows [ mingw64.windows.pthreads ];
 
@@ -53,7 +58,7 @@ let
       }
       // lib.optionalAttrs (!isWindows) {
         # Real d3d12.dll / d3d12core.dll PE binaries
-        dll = mkVkd3dProton mingw64.stdenv;
+        dll = dll-build;
       };
 
       meta = {
