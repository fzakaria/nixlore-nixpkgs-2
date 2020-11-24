From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.coincurve: init at 14.0.0
Date: Tue, 24 Nov 2020 07:55:21 +0000
Message-ID: <104748.patch.1a505fa82561@nixpkgs.nixlore.dev>
In-Reply-To: <104748@nixpkgs.nixlore.dev>
References: <104748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104748/commits/1a505fa82561ec84c989808619cf69a7d1ea0d85
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coincurve/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/coincurve/default.nix

diff --git a/pkgs/development/python-modules/coincurve/default.nix b/pkgs/development/python-modules/coincurve/default.nix
new file mode 100644
index 000000000000..f392e6da80dc
--- /dev/null
+++ b/pkgs/development/python-modules/coincurve/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, buildPythonPackage, fetchFromGitHub, pytest,
+  asn1crypto, cffi, pkg-config, autoconf, automake, libtool, libffi,
+  requests }:
+
+buildPythonPackage rec {
+  pname = "coincurve";
+  version = "14.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ofek";
+    repo = "coincurve";
+    rev = "v${version}";
+    sha256 = "0z765x9vpb82nx9d0kvqknyl5ad4fldha3nqsx1cydghskdd100r";
+  };
+
+  postPatch = ''
+      rm coincurve/_windows_libsecp256k1.py
+  '';
+
+  checkInputs = [ pytest ];
+  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
+  propagatedBuildInputs = [ asn1crypto cffi libffi requests ];
+
+  meta = with lib; {
+    description = "Cross-platform Python CFFI bindings for libsecp256k1";
+    homepage = "https://github.com/ofek/coincurve";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ siraben ];
+    platforms = lib.platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4bd5bd3f631..975b8d658d95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1265,6 +1265,8 @@ in {
 
   coilmq = callPackage ../development/python-modules/coilmq { };
 
+  coincurve = callPackage ../development/python-modules/coincurve { };
+
   coinmarketcap = callPackage ../development/python-modules/coinmarketcap { };
 
   ColanderAlchemy = callPackage ../development/python-modules/colanderalchemy { };
