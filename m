From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cacert: use buildcatrust build with python3Minimal
Date: Tue, 07 Jun 2022 00:43:08 +0000
Message-ID: <176646.patch.526a0b8047a1@nixpkgs.nixlore.dev>
In-Reply-To: <176646@nixpkgs.nixlore.dev>
References: <176646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176646/commits/526a0b8047a18e8e2b3cfb309408b2b83ccb7a89
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to avoid inifinite recursion with mailcap

Co-authored-by: Artturi <Artturin@artturin.com>
(cherry picked from commit 81c57a8407e943526cc5ba445ed2b65c87038b2d)
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ba565762d90..f338d7180461 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24076,7 +24076,10 @@ with pkgs;
 
   brise = callPackage ../data/misc/brise { };
 
-  cacert = callPackage ../data/misc/cacert { };
+  cacert = callPackage ../data/misc/cacert {
+    # avoid an infinite recursion through mailcap
+    buildcatrust = with python3Minimal.pkgs; toPythonApplication buildcatrust;
+  };
 
   caladea = callPackage ../data/fonts/caladea {};
 
