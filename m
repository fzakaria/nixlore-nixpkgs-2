From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] qt5: use makeScopeWithSplicing
Date: Fri, 05 May 2023 19:10:16 +0000
Message-ID: <230171.patch.9fa4c9ae86d2@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/9fa4c9ae86d2f633c77dcc51488b5f6b33772b29
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if there is more than one qt5 attr and this file is copied then the arg
to generateSplicesForMkScope should be changed
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 32dfb05ade00..20b76b06ad7b 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -127,6 +127,9 @@ let
       callPackage = self.newScope { inherit qtCompatVersion qtModule srcs stdenv; };
     in {
 
+      # remove before 23.11
+      overrideScope' = lib.warn "qt5 now uses makeScopeWithSplicing which does not have \"overrideScope'\", use \"overrideScope\"." self.overrideScope;
+
       inherit callPackage qtCompatVersion qtModule srcs;
 
       mkDerivationWith =
