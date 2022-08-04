From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] langkit_support: init at 22.0.0
Date: Thu, 04 Aug 2022 01:08:27 +0000
Message-ID: <185086.patch.e948cbf34679@nixpkgs.nixlore.dev>
In-Reply-To: <185086@nixpkgs.nixlore.dev>
References: <185086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185086/commits/e948cbf34679cdf239b1a259cdb5fc9d9802c4ee
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ada/langkit_support/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/ada/langkit_support/default.nix

diff --git a/pkgs/development/libraries/ada/langkit_support/default.nix b/pkgs/development/libraries/ada/langkit_support/default.nix
new file mode 100644
index 000000000000..85c9010bdcd8
--- /dev/null
+++ b/pkgs/development/libraries/ada/langkit_support/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, lib, fetchzip, gnat, gprbuild, gnatcoll-core, gnatcoll-iconv, gnatcoll-gmp, xmlada }:
+
+stdenv.mkDerivation rec {
+  pname = "langkit_support";
+  version = "22.0.0";
+  src = fetchzip {
+    url = "https://github.com/AdaCore/langkit/releases/download/v${version}/langkit_support-${version}.tar.gz";
+    hash = "sha256-WSDLpPinTXu8IyOZI8FlB72Bqe/IvhvbHGoEGjVSzeE=";
+  };
+
+  nativeBuildInputs = [
+    gnat
+    gnatcoll-core
+    gnatcoll-gmp
+    gnatcoll-iconv
+    gprbuild
+    xmlada
+  ];
+
+  LANGKIT_SUPPORT_BUILD_MODE = "prod";
+
+
+  buildPhase = ''
+    runHook preBuild
+    gprbuild -j0 -P langkit_support
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    gprinstall --mode=dev -P langkit_support -p -r --prefix=$out -a
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/AdaCore/langkit";
+    description = "Language creation framework";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ethindp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d56e7dc220e..64d87006085f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18170,6 +18170,8 @@ with pkgs;
 
   gom = callPackage ../development/libraries/gom { };
 
+  langkit_support = callPackage ../development/libraries/ada/langkit_support { };
+
   ace = callPackage ../development/libraries/ace { };
 
   atk = callPackage ../development/libraries/atk { };
