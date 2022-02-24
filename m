From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsx86Darwin -> pkgsx86_64Darwin
Date: Thu, 24 Feb 2022 13:24:11 +0000
Message-ID: <161657.patch.6a995fa92c89@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657/commits/6a995fa92c89e1e1656dfb587147957cc192bcc3
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The majority of Darwin maintainers was in favour of being explicit about the bitness

Co-authored-by: Uri Baghin <uri@canva.com>
---
 pkgs/top-level/stage.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 96ee8cd1265c..e5b349bc38b0 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -214,16 +214,16 @@ let
     } else throw "i686 Linux package set can only be used with the x86 family.";
 
     # x86_64-darwin packages for aarch64-darwin users to use with Rosetta for incompatible packages
-    pkgsx86Darwin = if stdenv.hostPlatform.isDarwin then nixpkgsFun {
+    pkgsx86_64Darwin = if stdenv.hostPlatform.isDarwin then nixpkgsFun {
       overlays = [ (self': super': {
-        pkgsx86Darwin = super';
+        pkgsx86_64Darwin = super';
       })] ++ overlays;
       localSystem = {
         parsed = stdenv.hostPlatform.parsed // {
           cpu = lib.systems.parse.cpuTypes.x86_64;
         };
       };
-    } else throw "x86 Darwin package set can only be used on Darwin systems.";
+    } else throw "x86_64 Darwin package set can only be used on Darwin systems.";
 
     # Extend the package set with zero or more overlays. This preserves
     # preexisting overlays. Prefer to initialize with the right overlays
