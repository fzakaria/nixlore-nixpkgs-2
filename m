From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] darwin.libunwind: remove useless checkReexportsHook
Date: Tue, 19 Jul 2022 14:08:39 +0000
Message-ID: <182094.patch.b2526445cd7a@nixpkgs.nixlore.dev>
In-Reply-To: <182094@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094/commits/b2526445cd7a8317f839cbd9db14952a0421ab7e
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix
index 885780eba75c..1a34081e9f06 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/libunwind.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, buildPackages, MacOSX-SDK }:
+{ stdenvNoCC, MacOSX-SDK }:
 
 stdenvNoCC.mkDerivation {
   pname = "libunwind";
@@ -7,8 +7,6 @@ stdenvNoCC.mkDerivation {
   dontUnpack = true;
   dontBuild = true;
 
-  nativeBuildInputs = [ buildPackages.darwin.checkReexportsHook ];
-
   installPhase = ''
     mkdir -p $out/include/mach-o
 
