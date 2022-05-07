From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] cgns: init at 4.3.0
Date: Sat, 07 May 2022 09:38:53 +0000
Message-ID: <171934.patch.0687521bdb2e@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/0687521bdb2e2dde8f9ddb7795324279208c900d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cgns/default.nix | 48 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/libraries/cgns/default.nix

diff --git a/pkgs/development/libraries/cgns/default.nix b/pkgs/development/libraries/cgns/default.nix
new file mode 100644
index 000000000000..710cf70f371c
--- /dev/null
+++ b/pkgs/development/libraries/cgns/default.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, hdf5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "CGNS";
+  version = "4.3.0";
+
+  outputs = [ "bin" "out" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "CGNS";
+    repo = "CGNS";
+    rev = "v${version}";
+    sha256 = "bVvauoZPOZiU9eudaZXtsEp1nTua4ydiDhOnTY8PL0o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    hdf5
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
+    "-DCGNS_BUILD_TESTING=ON"
+    "-DCGNS_ENABLE_TESTS=ON"
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    moveToOutput bin "''${!outputBin}"
+  '';
+
+  meta = with lib; {
+    description = "Standard for recording and recovering computer data associated with the numerical solution of fluid dynamics equations";
+    homepage = "https://cgns.github.io/";
+    license = licenses.zlib;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d6b698706c5..7fd27865998a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4567,6 +4567,8 @@ with pkgs;
 
   cfdg = callPackage ../tools/graphics/cfdg { };
 
+  cgns = callPackage ../development/libraries/cgns { };
+
   cglm = callPackage ../development/libraries/cglm { };
 
   cgreen = callPackage ../development/libraries/cgreen { };
