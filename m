From: "Felix Scheinost" <fesc@symentis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.jdk: Fix darwin build
Date: Mon, 31 Jan 2022 11:54:47 +0000
Message-ID: <157511.patch.5b1b83cb25a6@nixpkgs.nixlore.dev>
In-Reply-To: <157511@nixpkgs.nixlore.dev>
References: <157511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157511/commits/5b1b83cb25a68e32d1d6f1dfe233f7c5bc1c9106
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to how OpenJDK is a source build on Linux but using binaries from Azul the source build of JetbrainsRuntime (OpenJDK fork) is currently broken on Darwin.

I think it makes sense to use binaries for Darwin here as well.

I also updated from 11_0_13-b1751.25 to 11_0_15_1-b2043.56 as we currently have IDE version 2022.1.3 for which https://github.com/JetBrains/JetBrainsRuntime/blob/jbr11/README.md recommends this version.

I tested using `jetbrains.idea-community` which seems to work.
---
 .../compilers/jetbrains-jdk/darwin.nix        | 30 +++++++++++++++++++
 .../compilers/jetbrains-jdk/default.nix       | 23 ++------------
 .../compilers/jetbrains-jdk/meta.nix          | 18 +++++++++++
 .../compilers/jetbrains-jdk/version.nix       |  7 +++++
 pkgs/top-level/all-packages.nix               |  5 +++-
 5 files changed, 62 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/compilers/jetbrains-jdk/darwin.nix
 create mode 100644 pkgs/development/compilers/jetbrains-jdk/meta.nix
 create mode 100644 pkgs/development/compilers/jetbrains-jdk/version.nix

diff --git a/pkgs/development/compilers/jetbrains-jdk/darwin.nix b/pkgs/development/compilers/jetbrains-jdk/darwin.nix
new file mode 100644
index 000000000000..aff27ba90317
--- /dev/null
+++ b/pkgs/development/compilers/jetbrains-jdk/darwin.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchurl, openjdk11, jetbrains }:
+let
+  version = import ./version.nix;
+  dist = {
+    x86_64-darwin = {
+      arch = "osx-x64";
+      sha256 = "e+nI4gK7COE+Wp7mmBJYFPvv3nBWkzf49pBdaGNOdeM=";
+    };
+    aarch64-darwin = {
+      arch = "osx-aarch64";
+      sha256 = "4DpSwHNEES74WJhqJOny9ZP8ZYL44ufCKMxCJFrH7Yg=";
+    };
+  }."${stdenv.hostPlatform.system}";
+in
+stdenv.mkDerivation {
+  pname = "jetbrains-jdk";
+  version = version.full;
+  src = fetchurl {
+    # JBR with JCEF (bundled by default with editors)
+    url =
+      "https://cache-redirector.jetbrains.com/intellij-jbr/jbr_jcef-${version.major}-${dist.arch}-${version.minor}.tar.gz";
+    inherit (dist) sha256;
+  };
+  installPhase = ''
+    mkdir -p $out
+    mv * $out
+  '';
+  meta = import ./meta.nix { inherit openjdk11 lib; };
+  passthru = { home = "${jetbrains.jdk}/Contents/Home"; };
+}
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index b49898e9292a..66ab63bbdfd5 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -2,32 +2,15 @@
 
 openjdk11.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk";
-  version = "11_0_13-b1751.25";
-
+  version = (import ./version.nix).full;
   src = fetchFromGitHub {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    sha256 = "sha256-TPNYZUkAoiZfp7Ci3fslKnRNGY1lnyIhXYUt6J31lwI=";
+    sha256 = "4tRV6Owl8wY0kJlXDzhyv3fsGIQWREqLXS57Qgs+A2k=";
   };
   patches = [];
-  meta = with lib; {
-    description = "An OpenJDK fork to better support Jetbrains's products.";
-    longDescription = ''
-     JetBrains Runtime is a runtime environment for running IntelliJ Platform
-     based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
-     based on OpenJDK project with some modifications. These modifications
-     include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
-     support, ligatures, some fixes for native crashes not presented in
-     official build, and other small enhancements.
-
-     JetBrains Runtime is not a certified build of OpenJDK. Please, use at
-     your own risk.
-    '';
-    homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
-    inherit (openjdk11.meta) license platforms mainProgram;
-    maintainers = with maintainers; [ edwtjo ];
-  };
+  meta = import ./meta.nix { inherit openjdk11 lib; };
   passthru = oldAttrs.passthru // {
     home = "${jetbrains.jdk}/lib/openjdk";
   };
diff --git a/pkgs/development/compilers/jetbrains-jdk/meta.nix b/pkgs/development/compilers/jetbrains-jdk/meta.nix
new file mode 100644
index 000000000000..34e12fa47c31
--- /dev/null
+++ b/pkgs/development/compilers/jetbrains-jdk/meta.nix
@@ -0,0 +1,18 @@
+{ openjdk11, lib }:
+with lib; {
+  description = "An OpenJDK fork to better support Jetbrains's products.";
+  longDescription = ''
+    JetBrains Runtime is a runtime environment for running IntelliJ Platform
+    based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
+    based on OpenJDK project with some modifications. These modifications
+    include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
+    support, ligatures, some fixes for native crashes not presented in
+    official build, and other small enhancements.
+
+    JetBrains Runtime is not a certified build of OpenJDK. Please, use at
+    your own risk.
+  '';
+  homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
+  inherit (openjdk11.meta) license platforms mainProgram;
+  maintainers = with maintainers; [ edwtjo ];
+}
diff --git a/pkgs/development/compilers/jetbrains-jdk/version.nix b/pkgs/development/compilers/jetbrains-jdk/version.nix
new file mode 100644
index 000000000000..1d711a0b0434
--- /dev/null
+++ b/pkgs/development/compilers/jetbrains-jdk/version.nix
@@ -0,0 +1,7 @@
+rec {
+  # https://github.com/JetBrains/JetBrainsRuntime/tree/jbr11
+  # lists which version should be bundled with which version of the IDE
+  major = "11_0_15";
+  minor = "b2043.56";
+  full = "${major}-${minor}";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19d7b5f54c77..23b1be37e3b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27448,7 +27448,10 @@ with pkgs;
     vmopts = config.jetbrains.vmopts or null;
     jdk = jetbrains.jdk;
   }) // {
-    jdk = callPackage ../development/compilers/jetbrains-jdk {  };
+    jdk = if stdenv.isDarwin then
+      callPackage ../development/compilers/jetbrains-jdk/darwin.nix {  }
+    else
+      callPackage ../development/compilers/jetbrains-jdk {  };
   });
 
   jmusicbot = callPackage ../applications/audio/jmusicbot { };
