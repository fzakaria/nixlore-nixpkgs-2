From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ballerina: init at 2201.1.0
Date: Wed, 13 Jul 2022 05:47:05 +0000
Message-ID: <181319.patch.1be3859507a2@nixpkgs.nixlore.dev>
In-Reply-To: <181319@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319/commits/1be3859507a2ffd57a30349d3aac9ff8507b5dec
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ballerina/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/compilers/ballerina/default.nix

diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
new file mode 100644
index 000000000000..6de0bebb7863
--- /dev/null
+++ b/pkgs/development/compilers/ballerina/default.nix
@@ -0,0 +1,32 @@
+{ lib, makeWrapper, fetchzip, stdenv, openjdk }:
+let
+  version = "2201.1.0";
+  codeName = "swan-lake";
+in stdenv.mkDerivation {
+  pname = "ballerina";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
+    sha256 = "sha256-WZ6CvgnES1indYeMSuC3odDqwR2J27k+D8RktvHsELs=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    cp -rv distributions/ballerina-${version} $out
+    runHook postInstall
+  '';
+  preFixup = ''
+    wrapProgram $out/bin/bal --set JAVA_HOME ${openjdk}/lib/openjdk
+  '';
+
+  meta = with lib; {
+    description = "An open-source programming language for the cloud";
+    license = licenses.asl20;
+    platforms = openjdk.meta.platforms;
+    maintainers = with maintainers; [ eigengrau ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0f42fc7ef6d..9d45b70d5045 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12810,6 +12810,8 @@ with pkgs;
 
   avra = callPackage ../development/compilers/avra { };
 
+  ballerina = callPackage ../development/compilers/ballerina { };
+
   beekeeper-studio = callPackage ../development/tools/database/beekeeper-studio { };
 
   bigloo = callPackage ../development/compilers/bigloo { };
