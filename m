From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hop-cli: migrate to by-name
Date: Fri, 15 Sep 2023 06:49:48 +0000
Message-ID: <255235.patch.32e1030ac64d@nixpkgs.nixlore.dev>
In-Reply-To: <255235@nixpkgs.nixlore.dev>
References: <255235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255235/commits/32e1030ac64d12e8ec8809eb2f451c7cdbae2c59
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hop-cli/package.nix  | 49 ++++++++++++++++++++++++++++
 pkgs/tools/admin/hop-cli/default.nix | 49 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 ---
 3 files changed, 49 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/ho/hop-cli/package.nix
 delete mode 100644 pkgs/tools/admin/hop-cli/default.nix

diff --git a/pkgs/by-name/ho/hop-cli/package.nix b/pkgs/by-name/ho/hop-cli/package.nix
new file mode 100644
index 000000000000..6c710d205575
--- /dev/null
+++ b/pkgs/by-name/ho/hop-cli/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, openssl
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hop-cli";
+  version = "0.2.53";
+
+  src = fetchFromGitHub {
+    owner = "hopinc";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-DyM8OEgO2OtD/PD/I6Ys2Yg0gQMB21OnjFdDkWKw+Io=";
+  };
+
+  cargoHash = "sha256-R6Dbje6OEndJxyWJ8cR/QcfdIBw88Vfbve+EYGozWNc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  OPENSSL_NO_VENDOR = 1;
+
+  checkFlags = [
+    # This test fails on read-only filesystems
+    "--skip=commands::volumes::utils::test::test_parse_target_from_path_like"
+  ];
+
+  meta = with lib; {
+    mainProgram = "hop";
+    description = "Interact with Hop in your terminal";
+    homepage = "https://github.com/hopinc/cli";
+    changelog = "https://github.com/hopinc/cli/releases/tag/v${version}";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/tools/admin/hop-cli/default.nix b/pkgs/tools/admin/hop-cli/default.nix
deleted file mode 100644
index 794b5be90ef4..000000000000
--- a/pkgs/tools/admin/hop-cli/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, openssl
-, stdenv
-, CoreServices
-, Security
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hop-cli";
-  version = "0.2.53";
-
-  src = fetchFromGitHub {
-    owner = "hopinc";
-    repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-DyM8OEgO2OtD/PD/I6Ys2Yg0gQMB21OnjFdDkWKw+Io=";
-  };
-
-  cargoHash = "sha256-R6Dbje6OEndJxyWJ8cR/QcfdIBw88Vfbve+EYGozWNc=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreServices Security
-  ];
-
-  OPENSSL_NO_VENDOR = 1;
-
-  checkFlags = [
-    # This test fails on read-only filesystems
-    "--skip=commands::volumes::utils::test::test_parse_target_from_path_like"
-  ];
-
-  meta = with lib; {
-    mainProgram = "hop";
-    description = "Interact with Hop in your terminal";
-    homepage = "https://github.com/hopinc/cli";
-    changelog = "https://github.com/hopinc/cli/releases/tag/v${version}";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ techknowlogick ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 686ba1153771..df7d01272b44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16360,10 +16360,6 @@ with pkgs;
 
   hop = callPackage ../development/compilers/hop { };
 
-  hop-cli = callPackage ../tools/admin/hop-cli {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
-  };
-
   falcon = callPackage ../development/interpreters/falcon {
     stdenv = gcc10Stdenv;
   };
