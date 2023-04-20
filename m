From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] rpm: Fix hardcoded path
Date: Thu, 20 Apr 2023 20:38:17 +0000
Message-ID: <227334.patch.4e55b03aa10c@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334/commits/4e55b03aa10c2bc6becce6c54661178ff8fa62c8
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index af2458616279..dee55316c31a 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -48,8 +48,9 @@ stdenv.mkDerivation rec {
   preFixup = ''
     # Don't keep a reference to RPM headers or manpages
     for f in $out/lib/rpm/platform/*/macros; do
-      substituteInPlace $f --replace "$dev" "/rpm-dev-path-was-here"
-      substituteInPlace $f --replace "$man" "/rpm-man-path-was-here"
+      substituteInPlace "$f" \
+        --replace "$dev" "/rpm-dev-path-was-here" \
+        --replace "$man" "/rpm-man-path-was-here"
     done
 
     # Avoid macros like '%__ld' pointing to absolute paths
@@ -58,9 +59,7 @@ stdenv.mkDerivation rec {
     done
 
     # Avoid helper scripts pointing to absolute paths
-    for tool in find-provides find-requires; do
-      sed -i $out/lib/rpm/$tool -e "s#/usr/lib/rpm/#$out/lib/rpm/#"
-    done
+    substituteInPlace "$out/lib/rpm/"{find-provides,find-requires,check-rpaths-worker,check-rpaths} --replace '/usr/lib/rpm' "$out/lib/rpm"
 
     # symlinks produced by build are incorrect
     ln -sf $out/bin/{rpm,rpmquery}
