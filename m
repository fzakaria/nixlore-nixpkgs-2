From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: add jdk11 jre and headless jre #79490
Date: Sat, 19 Sep 2020 11:33:11 +0000
Message-ID: <98275.patch.3e9366ac9327@nixpkgs.nixlore.dev>
In-Reply-To: <98275@nixpkgs.nixlore.dev>
References: <98275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98275/commits/3e9366ac9327c1d8b7ba4fac660434f99f2918f8
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/jre.nix | 43 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            | 10 +++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/compilers/openjdk/jre.nix

diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
new file mode 100644
index 000000000000..f765564c1431
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/jre.nix
@@ -0,0 +1,43 @@
+{ jdk
+, runCommand
+, patchelf
+, lib
+, modules ? [
+  "java.base"
+  "java.compiler"
+  "java.datatransfer"
+  "java.desktop"
+  "java.instrument"
+  "java.logging"
+  "java.management"
+  "java.management.rmi"
+  "java.naming"
+  "java.net.http"
+  "java.prefs"
+  "java.rmi"
+  "java.scripting"
+  "java.security.jgss"
+  "java.security.sasl"
+  "java.se"
+  "java.smartcardio"
+  "java.sql"
+  "java.sql.rowset"
+  "java.transaction.xa"
+  "java.xml"
+  "java.xml.crypto"
+  "jdk.unsupported"
+]
+}:
+
+let
+  jre = runCommand "${jdk.name}-jre" rec {
+    nativeBuildInputs = [ patchelf ];
+    buildInputs = [ jdk ];
+    passthru = {
+      home = "${jre}";
+    };
+  }   ''
+      jlink --module-path ${jdk}/lib/openjdk/jmods --add-modules ${lib.concatStringsSep "," modules} --output $out
+      patchelf --shrink-rpath $out/bin/* $out/lib/jexec $out/lib/jspawnhelper $out/lib/*.so $out/lib/*/*.so
+  '';
+in jre
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b91dfd45534..bfa69f345978 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9179,6 +9179,14 @@ in
     else
       openjdk11.override { headless = true; };
 
+  openjdk11_jre = callPackage ../development/compilers/openjdk/jre.nix {
+    jdk = openjdk11;
+  };
+
+  openjdk11_headless_jre = callPackage ../development/compilers/openjdk/jre.nix {
+    jdk = openjdk11_headless;
+  };
+
   openjdk14-bootstrap =
     if adoptopenjdk-hotspot-bin-13.meta.available then
       adoptopenjdk-hotspot-bin-13
@@ -9223,6 +9231,8 @@ in
 
   jdk11 = openjdk11;
   jdk11_headless = openjdk11_headless;
+  jre11 = openjdk11_jre;
+  jre11_headless = openjdk11_headless_jre;
 
   jdk14 = openjdk14;
   jdk14_headless = openjdk14_headless;
