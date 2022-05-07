From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] adios2: init at 2.8.0
Date: Sat, 07 May 2022 09:39:03 +0000
Message-ID: <171934.patch.bbea35ced26b@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/bbea35ced26b812d7a64b308f05750501fed9a8c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ffs::ffs target cannot be found if we use external ffs (or evpath).
- Fe cannot use our enet package because this depends on GTkorvo fork.
---
 pkgs/development/libraries/adios2/default.nix | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/libraries/adios2/default.nix

diff --git a/pkgs/development/libraries/adios2/default.nix b/pkgs/development/libraries/adios2/default.nix
new file mode 100644
index 000000000000..382098eda618
--- /dev/null
+++ b/pkgs/development/libraries/adios2/default.nix
@@ -0,0 +1,74 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, perl
+, pkg-config
+, libffi
+, pugixml
+, nlohmann_json
+, libyamlcpp
+, atl
+, dill
+# , ffs
+# , enet
+# , evpath
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ADIOS2";
+  version = "2.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ornladios";
+    repo = "ADIOS2";
+    rev = "v${version}";
+    sha256 = "IiOmufc9WgCLlGEOyPber79Q/GHkJrRGlhg3eVdZ2FU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    libffi
+    pugixml
+    nlohmann_json
+    libyamlcpp
+    atl
+    dill
+    # ffs
+    # enet
+    # evpath
+  ];
+
+  cmakeFlags = [
+    "-DADIOS2_USE_EXTERNAL_DEPENDENCIES=ON"
+    "-DADIOS2_USE_EXTERNAL_ATL=ON"
+    "-DADIOS2_USE_EXTERNAL_DILL=ON"
+    # The following break build:
+    # "-DADIOS2_USE_EXTERNAL_FFS=ON"
+    # "-DADIOS2_USE_EXTERNAL_EVPATH=ON"
+    # "-DADIOS2_USE_EXTERNAL_ENET=ON"
+
+    # Does not handle absolute paths in libdir
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+
+    # Slow
+    "-DADIOS2_BUILD_EXAMPLES=OFF"
+  ];
+
+  postPatch = ''
+    patchShebangs cmake/install/post/generate-adios2-config.sh.in
+  '';
+
+  meta = with lib; {
+    description = "Adaptable Input/Output System";
+    homepage = "https://adios2.readthedocs.io/";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 470fcd3c075c..e1f28c3695f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16486,6 +16486,8 @@ with pkgs;
 
   activemq = callPackage ../development/libraries/apache-activemq { };
 
+  adios2 = callPackage ../development/libraries/adios2 { };
+
   adns = callPackage ../development/libraries/adns { };
 
   adslib = callPackage ../development/libraries/adslib { };
