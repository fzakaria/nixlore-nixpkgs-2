From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] asdcplib-carl: init at unstable-2021-10-28
Date: Fri, 05 Nov 2021 00:58:11 +0000
Message-ID: <144680.patch.acd627474c2a@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/acd627474c2a9486d714a574d2c0b0bff04550dc
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/asdcplib-carl/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/libraries/asdcplib-carl/default.nix

diff --git a/pkgs/development/libraries/asdcplib-carl/default.nix b/pkgs/development/libraries/asdcplib-carl/default.nix
new file mode 100644
index 000000000000..4e05fdadde42
--- /dev/null
+++ b/pkgs/development/libraries/asdcplib-carl/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, wafHook
+, python3
+, pkg-config
+, openssl
+, boost
+}:
+
+stdenv.mkDerivation rec {
+  pname = "asdcplib-carl";
+  version = "unstable-2021-10-28";
+
+  src = fetchFromGitHub {
+    owner = "cth103";
+    repo = "asdcplib";
+    rev = "8f23c6c904d17e468bf94397fee28e1242cb1651";
+    sha256 = "006ja8iclb4f3qx011p9qkjxza2ysxy060501rdz4q7a3fl3lvrz";
+  };
+
+  postPatch = ''
+    echo "0.1.6-${version}" > VERSION
+  '';
+
+  enableParallelBuilding = true;
+
+  propagatedBuildInputs = [
+    openssl
+  ];
+
+  buildInputs = [
+    boost
+  ];
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Open-source implementation of SMPTE and MXF Interop format";
+    homepage = "https://carlh.net/asdcplib";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 516412bdc711..155daca5916d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15797,6 +15797,8 @@ with pkgs;
 
   arsenal = callPackage ../tools/security/arsenal { };
 
+  asdcplib-carl = callPackage ../development/libraries/asdcplib-carl { };
+
   assimp = callPackage ../development/libraries/assimp { };
 
   asio_1_10 = callPackage ../development/libraries/asio/1.10.nix { };
