From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmit: init at 5.9.2
Date: Fri, 07 Jul 2023 10:10:33 +0000
Message-ID: <242032.patch.522fac92c4ab@nixpkgs.nixlore.dev>
In-Reply-To: <242032@nixpkgs.nixlore.dev>
References: <242032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242032/commits/522fac92c4abcfcf5c0c118a252b895a2fb35d5d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/transmit/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/networking/transmit/default.nix

diff --git a/pkgs/applications/networking/transmit/default.nix b/pkgs/applications/networking/transmit/default.nix
new file mode 100644
index 000000000000..e6254e8100af
--- /dev/null
+++ b/pkgs/applications/networking/transmit/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "transmit";
+  version = "5.9.2";
+
+  src = fetchurl {
+    url = "https://www.panic.com/transmit/d/Transmit%20${finalAttrs.version}.zip";
+    sha256 = "17d2a1n1c1048ln86bv8h4jhk6qsi2jdsdqy628kzrk4pm8174px";
+  };
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    unzip -d $out/Applications $src
+
+    runHook postInstall
+  '';
+  dontPatchShebangs = true;
+
+  meta = with lib; {
+    description = "macOS file transfer application";
+    homepage = "https://panic.com/transmit";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..07cbaa1eecb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13494,6 +13494,8 @@ with pkgs;
 
   translatepy = with python3.pkgs; toPythonApplication translatepy;
 
+  transmit = libsForQt5.callPackage ../applications/networking/transmit { };
+
   trash-cli = callPackage ../tools/misc/trash-cli { };
 
   trashy = callPackage ../tools/misc/trashy { };
