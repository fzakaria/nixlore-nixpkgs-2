From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildGoPackage: re-add unpackCmd
Date: Thu, 24 Sep 2020 09:30:40 +0000
Message-ID: <98632.patch.baa9726c0579@nixpkgs.nixlore.dev>
In-Reply-To: <98632@nixpkgs.nixlore.dev>
References: <98632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98632/commits/baa9726c05797e678f90c01e4655d4210eb781b4
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my previous commit removed it, but I guess it is used after all
---
 pkgs/development/go-packages/generic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 6391d527a5d8..5c1fee2a4faf 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -79,6 +79,8 @@ let
       combined = stdenv.mkDerivation {
         inherit (main) name;
 
+        unpackCmd = "cp -r $curSrc/* ./";
+
         unpackPhase = ''
           unpackFile "${main}"
         '' + lib.flip lib.concatMapStrings otherMajorVersions (drv: ''
