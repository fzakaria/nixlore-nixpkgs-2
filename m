From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] haskellPackages.reflection: disable test suite on darwin
Date: Fri, 18 Feb 2022 17:25:12 +0000
Message-ID: <160733.patch.028b0da11b68@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733/commits/028b0da11b68d72b86ab62d73f8b03d9be1f1343
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite crashes with a memory access violation or similar, seems
like a possible RTS bug, reported to reflection upstream for now.
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 825262fe4b47..3fa4f08f8525 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -282,6 +282,10 @@ self: super: ({
     '' + drv.postPatch or "";
   }) super.foldl;
 
+  # Strange crash in test suite
+  # https://github.com/ekmett/reflection/issues/51
+  reflection = dontCheck super.reflection;
+
 } // lib.optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin
 
   # https://github.com/fpco/unliftio/issues/87
