From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gcc: fix libgccjit cross: pass libcCross, threadsCross
Date: Thu, 23 Feb 2023 17:00:26 +0000
Message-ID: <217874.patch.d5898f07cf21@nixpkgs.nixlore.dev>
In-Reply-To: <217874@nixpkgs.nixlore.dev>
References: <217874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217874/commits/d5898f07cf21903f3fbbd5749b5a0716f61f2779
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit, `pkgsCross.*.libgccjit` would fail because
libcCross and threadsCross were not being passed to libgccjit in
all-packages.nix.  These are boilerplate parameters that are
repeated several times in all-packages.nix, so at some point we
should probably make them default arguments of
gcc/${version}/default.nix.

This commit fixes the problem by passing the missing parameters.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88ccaa08de4b..6f8b94cf73ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15539,6 +15539,8 @@ with pkgs;
     langJit = true;
     enablePlugin = true;
     enableLTO = false;
+    libcCross = if stdenv.targetPlatform != stdenv.buildPlatform then libcCross else null;
+    threadsCross = if stdenv.targetPlatform != stdenv.buildPlatform then threadsCross else {};
   };
 
   gcj = gcj6;
