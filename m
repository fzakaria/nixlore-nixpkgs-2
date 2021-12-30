From: "Moritz Lutz" <moritz.lutz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] added meta
Date: Thu, 30 Dec 2021 15:09:47 +0000
Message-ID: <152723.patch.b701063283e5@nixpkgs.nixlore.dev>
In-Reply-To: <152723@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723/commits/b701063283e55a764761c4f28fc45b398ecc294c
X-GitHub-Login: lutzmor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed it because i thought it inherits from sourcebuild but brain lag ...
---
 .../compilers/jetbrains-jdk/prebuild.nix         | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
index 3b7b6ad77843..8638bab4d401 100644
--- a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
@@ -20,7 +20,21 @@ openjdk11.overrideAttrs (oldAttrs: rec {
   '';
 
   meta = with lib; {
-    maintainers = with maintainers; [ lutzmor ];
+    description = "An OpenJDK fork to better support Jetbrains's products.";
+    longDescription = ''
+     JetBrains Runtime is a runtime environment for running IntelliJ Platform
+     based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
+     based on OpenJDK project with some modifications. These modifications
+     include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
+     support, ligatures, some fixes for native crashes not presented in
+     official build, and other small enhancements.
+
+     JetBrains Runtime is not a certified build of OpenJDK. Please, use at
+     your own risk.
+    '';
+    homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
+    inherit (openjdk11.meta) license platforms mainProgram;
+    maintainers = with maintainers; [ edwtjo petabyteboy ];
   };
 
   passthru = oldAttrs.passthru // {
