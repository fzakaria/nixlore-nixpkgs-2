From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cc-wrapper: use nativePrefix on darwin as well
Date: Wed, 30 Dec 2020 21:38:09 +0000
Message-ID: <107995.patch.3bdb27c0ae4f@nixpkgs.nixlore.dev>
In-Reply-To: <107995@nixpkgs.nixlore.dev>
References: <107995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107995/commits/3bdb27c0ae4fa5b2c8ce2a97e2f7482325fdf9df
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work the same as in linux. We just need a prefix where the
toolchain resides. By default, this is /usr on Darwin / macOS with
XCode Command Line Tools.
---
 pkgs/build-support/cc-wrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0855c27eff49..cc63f893deca 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -164,9 +164,9 @@ stdenv.mkDerivation {
     ''
 
     + (if nativeTools then ''
-      echo ${if targetPlatform.isDarwin then cc else nativePrefix} > $out/nix-support/orig-cc
+      echo ${nativePrefix} > $out/nix-support/orig-cc
 
-      ccPath="${if targetPlatform.isDarwin then cc else nativePrefix}/bin"
+      ccPath="${nativePrefix}/bin"
     '' else ''
       echo $cc > $out/nix-support/orig-cc
 
