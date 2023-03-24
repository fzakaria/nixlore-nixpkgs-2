From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rustworkx: init at 0.12.1
Date: Fri, 24 Mar 2023 17:36:44 +0000
Message-ID: <222922.patch.db18f3498e30@nixpkgs.nixlore.dev>
In-Reply-To: <222922@nixpkgs.nixlore.dev>
References: <222922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222922/commits/db18f3498e3053a1d4c4a274856041ac0f16e3a0
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rustworkx/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/rustworkx/default.nix

diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
new file mode 100644
index 000000000000..09f15fdc1c94
--- /dev/null
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -0,0 +1,47 @@
+{ fetchFromGitHub
+, buildPythonPackage
+, rustPlatform
+, setuptools-rust
+, numpy
+, fixtures
+, networkx
+, libiconv
+, stdenv
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "rustworkx";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "Qiskit";
+    repo = pname;
+    rev = version;
+    hash = "sha256-d/KCxhJdyzhTjwJZ+GsXJE4ww30iPaXcPngpCi4hBZw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-imhiPj763iumRQb+oeBOpICD1nCvzZx+3yQWu1QRRQQ=";
+  };
+
+  nativeBuildInputs = [ setuptools-rust ] ++ (with rustPlatform; [
+    cargoSetupHook
+    rust.cargo
+    rust.rustc
+  ]);
+
+  buildInputs = [ numpy ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
+
+  checkInputs = [ fixtures networkx ];
+
+  pythonImportsCheck = [ "rustworkx" ];
+
+  meta = with lib; {
+    description = "A high performance Python graph library implemented in Rust.";
+    homepage = "https://github.com/Qiskit/rustworkx";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ed831a95adf..4a537263b58e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12071,6 +12071,8 @@ self: super: with self; {
 
   tzlocal = callPackage ../development/python-modules/tzlocal { };
 
+  rustworkx = callPackage ../development/python-modules/rustworkx { };
+
   uamqp = callPackage ../development/python-modules/uamqp {
     openssl = pkgs.openssl_1_1;
     inherit (pkgs.darwin.apple_sdk.frameworks) CFNetwork CoreFoundation Security;
