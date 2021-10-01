From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsmu: init at 1.0.3
Date: Fri, 01 Oct 2021 18:26:53 +0000
Message-ID: <140185.patch.fdd097caaf7a@nixpkgs.nixlore.dev>
In-Reply-To: <140185@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185/commits/fdd097caaf7a49138706ed8065ad4944bd15de59
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with optional python module (with pysmu alias)
---
 pkgs/development/libraries/libsmu/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  5 ++
 4 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/libraries/libsmu/default.nix

diff --git a/pkgs/development/libraries/libsmu/default.nix b/pkgs/development/libraries/libsmu/default.nix
new file mode 100644
index 000000000000..4f4e4978a0b5
--- /dev/null
+++ b/pkgs/development/libraries/libsmu/default.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkgconfig
+, libusb
+, boost
+, doxygen
+, pythonSupport ? false
+, python
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsmu";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0m3bfrs1ipv2mvfhvfsmaw30xl5f7pdw70pd5ahj3lgiyfss74z3";
+  };
+
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt --replace "/etc/udev/rules.d" "${placeholder "out"}/etc/udev/rules.d"
+  '';
+
+  nativeBuildInputs = with python.pkgs; [
+    cmake
+    pkgconfig
+    doxygen
+  ]
+  ++ lib.optionals (pythonSupport) [
+    python
+    cython
+    python.pkgs.setuptools
+  ]
+  ;
+
+  buildInputs = [
+    libusb
+    boost
+  ];
+
+  meta = with lib; {
+    description = "Software abstractions for the ADALM1000 USB SMU";
+    homepage = "https://analogdevicesinc.github.io/libsmu/";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = [ maintainers.evils ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 368a2ddb9f75..9004fc995427 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20650,6 +20650,8 @@ with pkgs;
 
   libslirp = callPackage ../development/libraries/libslirp { };
 
+  libsmu = callPackage ../development/libraries/libsmu { };
+
   libsndfile = callPackage ../development/libraries/libsndfile {
     inherit (darwin.apple_sdk.frameworks) Carbon AudioToolbox;
   };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 77088aa1bef2..1a1af060fc6f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -154,6 +154,7 @@ mapAliases ({
   pysmart-smartx = pysmart; # added 2021-10-22
   pyspotify = throw "pyspotify has been removed because Spotify stopped supporting libspotify"; # added 2022-05-29
   pytest_6 = pytest; # added 2022-02-10
+  pysmu = libsmu; # added 2021-09-19
   pytestcov = pytest-cov; # added 2021-01-04
   pytest-pep8 = pytestpep8; # added 2021-01-04
   pytest-pep257 = throw "pytest-pep257 was removed, as the pep257 package was migrated into pycodestyle"; # added 2022-04-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04c9ec2047cb..0fbf7f4d5cc3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5205,6 +5205,11 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libsmu = toPythonModule (pkgs.libsmu.override {
+    pythonSupport = true;
+    inherit python;
+  });
+
   libsoundtouch = callPackage ../development/python-modules/libsoundtouch { };
 
   libthumbor = callPackage ../development/python-modules/libthumbor { };
