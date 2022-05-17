From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: add pkgconfig file
Date: Tue, 17 May 2022 15:50:50 +0000
Message-ID: <173412.patch.fd2ae0765496@nixpkgs.nixlore.dev>
In-Reply-To: <173412@nixpkgs.nixlore.dev>
References: <173412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173412/commits/fd2ae0765496847bf8b7ddbe08f92d54ec707ea5
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way we write stb into $out/include makes it useful
to add a pkg-config file aswell.
---
 pkgs/development/libraries/stb/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/stb/default.nix b/pkgs/development/libraries/stb/default.nix
index 22a97d890e56..81789349246a 100644
--- a/pkgs/development/libraries/stb/default.nix
+++ b/pkgs/development/libraries/stb/default.nix
@@ -14,8 +14,17 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/include/stb
+    mkdir -p $out/include/stb $out/lib/pkgconfig
     cp *.h $out/include/stb/
+
+    cat << EOF > $out/lib/pkgconfig/stb.pc
+    prefix=''${out}
+    includedir=\''${prefix}/include/stb
+    Cflags: -I\''${includedir}
+    Name: stb
+    Version: ''${version}
+    Description: stb
+    EOF
   '';
 
   meta = with lib; {
