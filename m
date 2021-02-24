From: "Jeffrey Lau" <jeffrey.lau@ribose.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rnp: init at 0.15.0
Date: Wed, 24 Feb 2021 11:50:21 +0000
Message-ID: <114238.patch.73e8ab286876@nixpkgs.nixlore.dev>
In-Reply-To: <114238@nixpkgs.nixlore.dev>
References: <114238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114238/commits/73e8ab2868761cfe873c9f80c703e8b5a80c0806
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rnp/default.nix | 48 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/tools/security/rnp/default.nix

diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
new file mode 100644
index 000000000000..24b80a802b11
--- /dev/null
+++ b/pkgs/tools/security/rnp/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, botan2
+, bzip2
+, cmake
+, fetchFromGitHub
+, json_c
+, pkg-config
+, zlib
+}:
+let
+  version = "0.15.0";
+in
+stdenv.mkDerivation rec {
+  pname = "rnp";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "rnpgp";
+    repo = "rnp";
+    rev = "v${version}";
+    sha256 = "1vpc37c3fb1lhfaywd0pzi42lw0vadav4xgdfkzlr27759hfmhxc";
+  };
+
+  buildInputs = [ zlib bzip2 json_c botan2 ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DBUILD_SHARED_LIBS=on"
+    "-DBUILD_TESTING=off"
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  outputs = [ "out" "lib" "dev" ];
+
+  preConfigure = ''
+    echo "v${version}" > version.txt
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/rnpgp/rnp";
+    description = "High performance C++ OpenPGP library, fully compliant to RFC 4880";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ribose-jeffreylau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1c36fc0c57d..2400ae18fc68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7879,6 +7879,8 @@ in
 
   rnnoise-plugin = callPackage ../development/libraries/rnnoise-plugin {};
 
+  rnp = callPackage ../tools/security/rnp { };
+
   rnv = callPackage ../tools/text/xml/rnv { };
 
   rosie = callPackage ../tools/text/rosie { };
