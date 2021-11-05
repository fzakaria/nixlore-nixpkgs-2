From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libdcp: init at unstable-20220116
Date: Fri, 05 Nov 2021 00:58:13 +0000
Message-ID: <144680.patch.92af91bdab82@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/92af91bdab82277bb4213d13e3151da32b3eb1e7
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdcp/default.nix | 92 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/libraries/libdcp/default.nix

diff --git a/pkgs/development/libraries/libdcp/default.nix b/pkgs/development/libraries/libdcp/default.nix
new file mode 100644
index 000000000000..832e5f6ae27e
--- /dev/null
+++ b/pkgs/development/libraries/libdcp/default.nix
@@ -0,0 +1,92 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, wafHook
+, python3
+, pkg-config
+, openssl
+, boost
+, libxmlxx
+, xmlsec
+, libxslt
+, graphicsmagick
+, libsndfile
+, openjpeg
+, asdcplib-carl
+, libcxml
+, xercesc
+, libtool
+, libsigcxx
+, llvmPackages
+}:
+
+let
+  openjpeg-patched = openjpeg.overrideAttrs (origAttrs: {
+    patches = (origAttrs.patches or [ ]) ++ [
+      (fetchpatch {
+        url = "https://github.com/cth103/openjpeg/commit/a1403c2e2e71c6252d97abf9ddca421ce925d456.patch";
+        sha256 = "1vc77rnw6yc3drksp6wzii9lw3jg0ykjw446s90ym2h52mhjr45x";
+      })
+    ];
+  });
+in
+stdenv.mkDerivation rec {
+  pname = "libdcp";
+  version = "unstable-20220116";
+
+  src = fetchFromGitHub {
+    owner = "cth103";
+    repo = "libdcp";
+    rev = "81c6fcba23f5c037f52c3324f4134e81d4f5d5c6";
+    sha256 = "1ay89xb99p5f74k9w8k9bil26a11vwyy1ap7jgv7mbgchdq0dy2l";
+  };
+
+  postPatch = ''
+    substituteInPlace wscript \
+      --replace "this_version = " "this_version = 'v${version}' #" \
+      --replace "last_version = " "last_version = 'v${version}' #"
+  '';
+
+  wafConfigureFlags = [
+    # Tests require private non-distributable data.
+    "--disable-tests"
+    "--disable-benchmarks"
+
+    "--enable-openmp"
+  ];
+
+  enableParallelBuilding = true;
+
+  propagatedBuildInputs = [
+    asdcplib-carl
+    openssl
+    xercesc
+    xmlsec
+    libxmlxx
+    libsigcxx
+    libxslt
+  ];
+
+  buildInputs = [
+    boost
+    graphicsmagick
+    libsndfile
+    openjpeg-patched
+    libcxml
+    libtool
+  ] ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Library to read and write Digital Cinema Packages using JPEG2000 and PCM data, including KDMs";
+    homepage = "https://carlh.net/libdcp";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7d99eb8c236..e838fad5b17b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17638,6 +17638,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
+  libdcp = callPackage ../development/libraries/libdcp { };
+
   libde265 = callPackage ../development/libraries/libde265 {};
 
   libdeflate = callPackage ../development/libraries/libdeflate { };
