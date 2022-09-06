From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riff: init at 1.0.0
Date: Tue, 06 Sep 2022 16:11:19 +0000
Message-ID: <190026.patch.f8d1a4b98184@nixpkgs.nixlore.dev>
In-Reply-To: <190026@nixpkgs.nixlore.dev>
References: <190026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190026/commits/f8d1a4b98184fbc8160d72f18af7def70d763492
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/riff/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/riff/default.nix

diff --git a/pkgs/development/tools/riff/default.nix b/pkgs/development/tools/riff/default.nix
new file mode 100644
index 000000000000..dd390f283bc8
--- /dev/null
+++ b/pkgs/development/tools/riff/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, openssl
+, pkg-config
+, rustPlatform
+, SystemConfiguration
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "riff";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "DeterminateSystems";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-q1cI7G/c7kVwMFMjbmdbNdrU6GHVmxTxcLbAfLaMEYU=";
+  };
+
+  cargoSha256 = "sha256-vmv7SOQqAPzYgKoTJKdiRrJ5t8iU1QlZy+VSlv8FRQE";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ];
+
+  meta = with lib; {
+    homepage = "https://github.com/DeterminateSystems/riff";
+    description = "A tool that automatically provides external dependencies for software projects";
+    license = licenses.mpl20;
+    maintainers = teams.determinatesystems.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc41958306ea..6adb4d5d163a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10434,6 +10434,10 @@ with pkgs;
   riemann_c_client = callPackage ../tools/misc/riemann-c-client { };
   riemann-tools = callPackage ../tools/misc/riemann-tools { };
 
+  riff = callPackage ../development/tools/riff {
+    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
+  };
+
   ripmime = callPackage ../tools/networking/ripmime {};
 
   rkflashtool = callPackage ../tools/misc/rkflashtool { };
