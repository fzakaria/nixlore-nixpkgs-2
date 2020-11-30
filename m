From: "Nicholas von Klitzing" <nicholas.v.klitzing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Added etebase-py library
Date: Mon, 30 Nov 2020 21:28:46 +0000
Message-ID: <105496.patch.7b4575717064@nixpkgs.nixlore.dev>
In-Reply-To: <105496@nixpkgs.nixlore.dev>
References: <105496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105496/commits/7b45757170642608959a2de323a4818f523775c7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/etebase/default.nix        | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/etebase/default.nix

diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
new file mode 100644
index 000000000000..d91e6396cc6a
--- /dev/null
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -0,0 +1,62 @@
+{ lib,
+  wheel,
+  rustPlatform,
+  pipInstallHook,
+  setuptools-rust,
+  python,
+  msgpack,
+  requests,
+  openssl,
+  perl,
+  rustfmt,
+  fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "etebase";
+  version = "0.31.1";
+
+  src = fetchFromGitHub {
+    owner = "etesync";
+    repo = "etebase-py";
+    rev = "950902a520417eaaf34d2c5e5e590ddb3c90358e";
+    sha256 = "163iw64l8lwawf84qswcjsq9p8qddv9ysjrr3dzqpqxb2yb0sy39";
+    fetchSubmodules = true;
+  };
+
+    
+  cargoSha256 = "0w8ypl6kj1mf6ahbdiwbd4jw6ldxdaig47zwk91jjsww5lbyx4lf";
+
+  nativeBuildInputs = [
+    rustfmt
+    perl
+    openssl
+    pipInstallHook
+    setuptools-rust
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    python
+    msgpack
+  ];
+
+  doCheck = false;
+  doInstallCheck = true;
+  
+  buildPhase = ''
+    ${python.interpreter} setup.py bdist_wheel
+  '';
+
+  installPhase = ''
+    pipInstallPhase
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.etebase.com/";
+    description = "A Python client library for Etebase";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ 3699n ];
+  };
+  
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ee90734ecb8..304e76fd6ab8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1951,6 +1951,8 @@ in {
 
   etelemetry = callPackage ../development/python-modules/etelemetry { };
 
+  etebase = callPackage ../development/python-modules/etebase { };
+  
   etesync = callPackage ../development/python-modules/etesync { };
 
   eth-hash = callPackage ../development/python-modules/eth-hash { };
