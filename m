From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] stdenv: warn about use of inherited lib
Date: Sat, 30 Jan 2021 10:25:27 +0000
Message-ID: <111284.patch.32e8cec5d9be@nixpkgs.nixlore.dev>
In-Reply-To: <111284@nixpkgs.nixlore.dev>
References: <111284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111284/commits/32e8cec5d9be7963c3cc23541c2679a4a5989348
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index c7c3bb9f3f3f..125eff9aec57 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -152,9 +152,12 @@ let
         inherit lib config stdenv;
       }) mkDerivation;
 
-      # For convenience, bring in the library functions in lib/ so
-      # packages don't have to do that themselves.
-      inherit lib;
+      # Slated for deprecation in 21.11
+      lib = builtins.trace ( "Warning: `stdenv.lib` is deprecated "
+                           + "and will be removed in the next release. "
+                           + "Please use `pkgs.lib` instead. "
+                           + "For more information see https://github.com/NixOS/nixpkgs/issues/108938")
+                           lib;
 
       inherit fetchurlBoot;
 
