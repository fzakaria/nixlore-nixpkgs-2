From: "booklearner" <booklearner@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spin-framework: init at `0.2.0`
Date: Wed, 18 May 2022 02:08:59 +0000
Message-ID: <173444.patch.5a1f603e7b7a@nixpkgs.nixlore.dev>
In-Reply-To: <173444@nixpkgs.nixlore.dev>
References: <173444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173444/commits/5a1f603e7b7a0feeea3983afcc1a146ed0786f7b
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/spin-framework/default.nix            | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/web/spin-framework/default.nix

diff --git a/pkgs/development/web/spin-framework/default.nix b/pkgs/development/web/spin-framework/default.nix
new file mode 100644
index 000000000000..5726260ced91
--- /dev/null
+++ b/pkgs/development/web/spin-framework/default.nix
@@ -0,0 +1,23 @@
+{ rustPlatform, fetchFromGitHub, lib }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "spin-framework";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "fermyon";
+    repo = "spin";
+    rev = "v${version}";
+    sha256 = "sha256-ilRjwBssSKwYEouhCxcryygzBDA+W1X9jGySAFL+EfU=";
+  };
+
+  cargoSha256 = lib.fakeSha256;
+
+  meta = with lib; {
+    description = "Spin is an open source framework for building and running fast, secure, and composable cloud microservices with WebAssembly";
+    homepage = "https://spin.fermyon.dev/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ booklearner ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27a7b1bf6a30..fe54b43db094 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16805,6 +16805,8 @@ with pkgs;
 
   spin = callPackage ../development/tools/analysis/spin { };
 
+  spin-framework = callPackage ../development/web/spin-framework { };
+
   spirv-headers = callPackage ../development/libraries/spirv-headers { };
   spirv-tools = callPackage ../development/tools/spirv-tools { };
 
