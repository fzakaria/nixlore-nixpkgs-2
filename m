From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cagebreak: merge contrib output with regular output
Date: Fri, 07 May 2021 17:38:41 +0000
Message-ID: <122059.patch.9309f19ea26d@nixpkgs.nixlore.dev>
In-Reply-To: <122059@nixpkgs.nixlore.dev>
References: <122059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122059/commits/9309f19ea26d2824d404c83687f7325e6578aad2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/cagebreak/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
index 260d94fd80a2..d88bc0cdbdfe 100644
--- a/pkgs/applications/window-managers/cagebreak/default.nix
+++ b/pkgs/applications/window-managers/cagebreak/default.nix
@@ -53,11 +53,6 @@ stdenv.mkDerivation rec {
     wlroots
   ];
 
-  outputs = [
-    "out"
-    "contrib"
-  ];
-
   mesonFlags = [
     "-Dman-pages=true"
     "-Dversion_override=${version}"
@@ -70,8 +65,8 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    install -d $contrib/share/cagebreak/
-    install -m644 $src/examples/config $contrib/share/cagebreak/
+    install -d $out/share/cagebreak/
+    install -m644 $src/examples/config $out/share/cagebreak/
   '';
 
   postFixup = lib.optionalString withXwayland ''
