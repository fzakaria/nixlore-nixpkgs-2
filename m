From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.jdk.src: implement fix for case sensitivity
Date: Mon, 19 Sep 2022 15:43:36 +0000
Message-ID: <191938.patch.fcfdb620c898@nixpkgs.nixlore.dev>
In-Reply-To: <191938@nixpkgs.nixlore.dev>
References: <191938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191938/commits/fcfdb620c89872c13320ffce3263bdc349a762eb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/default.nix        | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 27ea63173b20..147cf2f10981 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -13,10 +13,20 @@ openjdk17.overrideAttrs (oldAttrs: rec {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    hash =
-     # Upstream issue: https://github.com/JetBrains/JetBrainsRuntime/issues/163
-     if stdenv.isDarwin then "sha256-ExRvjs53rIuhUx4oCgAqu1Av3CNAgmE1ZlN0srEh3XM="
-     else "sha256-O+OIDRJcIsb/vhO2+SYuYdUYWYTGkBcQ9cHTExLIFDE=";
+    hash = "sha256-ExRvjs53rIuhUx4oCgAqu1Av3CNAgmE1ZlN0srEh3XM=";
+    # Implement https://github.com/JetBrains/JetBrainsRuntime/pull/172
+    postFetch = ''
+      pushd "$out"/test/jdk/jb/java/awt
+      if [ "$(stat -c %i font)" != "$(stat -c %i Font)" ]; then
+        # case-sensitive filesystem
+        rmdir font
+      else
+        # case-insensitive filesystem
+        mv font _Font
+        mv _Font Font
+      fi
+      popd
+    '';
   };
 
   meta = with lib; {
