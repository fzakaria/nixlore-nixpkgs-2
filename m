From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] tests.cc-wrapper: filter unavailable gcc
Date: Thu, 07 Sep 2023 00:49:45 +0000
Message-ID: <253752.patch.e0898be1c52d@nixpkgs.nixlore.dev>
In-Reply-To: <253752@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752/commits/e0898be1c52d62d89071f95fffc39ee468201fbe
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 8bc9a7844ff5..41be8cce9c96 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -27,7 +27,11 @@ with pkgs;
         (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.isx86_64) &&
         (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
       )) [
+        # Is a throw
         (filter (n: !lib.hasSuffix "MultiStdenv" n))
+      ] ++ [
+        # Has to be after the previous filter
+        (filter (n: lib.meta.availableOn stdenv.hostPlatform pkgs.${n}.cc ))
       ]);
     in lib.genAttrs pkgSets (name: callPackage ./cc-wrapper { stdenv = pkgs.${name}; });
   in recurseIntoAttrs {
