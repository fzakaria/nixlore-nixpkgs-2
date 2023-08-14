From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notkomga: check if issue resolved
Date: Mon, 14 Aug 2023 19:39:06 +0000
Message-ID: <249180.patch.9237ec8a0359@nixpkgs.nixlore.dev>
In-Reply-To: <249180@nixpkgs.nixlore.dev>
References: <249180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249180/commits/9237ec8a0359eef3c994655ece414501bd959a70
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/komga/default.nix    |  4 ++--
 pkgs/servers/notkomga/default.nix | 38 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  1 +
 3 files changed, 41 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/servers/notkomga/default.nix

diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
index e85fbbdef359..a4a573261215 100644
--- a/pkgs/servers/komga/default.nix
+++ b/pkgs/servers/komga/default.nix
@@ -1,12 +1,12 @@
 { lib
-, stdenvNoCC
+, stdenvnoCC
 , fetchurl
 , makeWrapper
 , jdk17_headless
 , nixosTests
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvnoCC.mkDerivation rec {
   pname = "komga";
   version = "1.3.0";
 
diff --git a/pkgs/servers/notkomga/default.nix b/pkgs/servers/notkomga/default.nix
new file mode 100644
index 000000000000..30e7098cbbfa
--- /dev/null
+++ b/pkgs/servers/notkomga/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, makeWrapper
+, jdk17_headless
+, nixosTests
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "notkomga";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/gotson/${pname}/releases/download/v${version}/${pname}-${version}.jar";
+    sha256 = "sha256-7/Q4POz2MyS8he3E5F/Delmwc4/EHCoXXz5EAnzVwFk=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildCommand = ''
+    makeWrapper ${jdk17_headless}/bin/java $out/bin/komga --add-flags "-jar $src"
+  '';
+
+  passthru.tests = {
+    komga = nixosTests.komga;
+  };
+
+  meta = with lib; {
+    description = "Free and open source comics/mangas server";
+    homepage = "https://komga.org/";
+    license = licenses.mit;
+    platforms = jdk17_headless.meta.platforms;
+    maintainers = with maintainers; [ govanify ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ce71f677689..657b368b251c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5695,6 +5695,7 @@ with pkgs;
   klog = qt5.callPackage ../applications/radio/klog { };
 
   komga = callPackage ../servers/komga { };
+  notkomga = callPackage ../servers/notkomga { };
 
   komorebi = callPackage ../applications/graphics/komorebi { };
 
