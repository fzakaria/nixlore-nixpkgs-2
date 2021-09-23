From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openfec: init at 1.4.2.4
Date: Thu, 23 Sep 2021 01:18:09 +0000
Message-ID: <139054.patch.474e148261ee@nixpkgs.nixlore.dev>
In-Reply-To: <139054@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054/commits/474e148261ee9a64123eef0a1497e5071347e369
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openfec/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/openfec/default.nix

diff --git a/pkgs/development/libraries/openfec/default.nix b/pkgs/development/libraries/openfec/default.nix
new file mode 100644
index 000000000000..fa65e9b74171
--- /dev/null
+++ b/pkgs/development/libraries/openfec/default.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "openfec";
+  version = "1.4.2.4";
+
+  src = fetchFromGitHub {
+    owner = "roc-streaming";
+    repo = "openfec";
+    rev = "v${version}";
+    sha256 = "0aj0dabqymf9rxqir21jsk8n2rhfwywqiwwafyw3dq2123xapim3";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DDEBUG:STRING=OFF"
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib $out/include
+    cp -d ../bin/Release/eperftool \
+      ../bin/Release/simple_client \
+      ../bin/Release/simple_server \
+      ../bin/Release/test_code_params \
+      ../bin/Release/test_create_instance \
+      ../bin/Release/test_encoder_instance \
+      $out/bin
+    cp -d ../bin/Release/libopenfec.so \
+      ../bin/Release/libopenfec.so.1 \
+      ../bin/Release/libopenfec.so.1.4.2 \
+      $out/lib
+    cp -R -d ../src $out/include/openfec
+  '';
+
+  meta = with lib; {
+    description = "Application-level Forward Erasure Correction codes";
+    homepage = "https://github.com/roc-streaming/openfec";
+    license = licenses.cecill-c;
+    maintainers = with maintainers; [ iclanzan ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e65913da9673..1dbfa35b0111 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26521,6 +26521,8 @@ with pkgs;
 
   opencpn = callPackage ../applications/misc/opencpn { };
 
+  openfec = callPackage ../development/libraries/openfec { };
+
   openfx = callPackage ../development/libraries/openfx {};
 
   openimageio = callPackage ../applications/graphics/openimageio { };
