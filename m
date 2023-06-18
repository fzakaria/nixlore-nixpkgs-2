From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.stdenv.hooks.reproducible-builds: fix mistake
Date: Sun, 18 Jun 2023 01:09:06 +0000
Message-ID: <238343.patch.753445f8f97d@nixpkgs.nixlore.dev>
In-Reply-To: <238343@nixpkgs.nixlore.dev>
References: <238343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238343/commits/753445f8f97dc8aa56434c44fe77c53eaec043be
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 287960743168ac2984d524cc8ae9986950130154)
---
 pkgs/test/stdenv/hooks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index ba5da511c6fe..eb1b3f61bda6 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -115,7 +115,7 @@
     name = "test-reproducible-builds";
     buildCommand = ''
       # can't be tested more precisely because the value of random-seed changes depending on the output
-      [[ $env.NIX_CFLAGS_COMPILE =~ "-frandom-seed=" ]]
+      [[ $NIX_CFLAGS_COMPILE =~ "-frandom-seed=" ]]
       touch $out
     '';
   };
