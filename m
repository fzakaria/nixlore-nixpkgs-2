From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sea-orm-cli: init at 0.9.1
Date: Sat, 30 Jul 2022 14:26:46 +0000
Message-ID: <183971.patch.25e9cf3d503b@nixpkgs.nixlore.dev>
In-Reply-To: <183971@nixpkgs.nixlore.dev>
References: <183971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183971/commits/25e9cf3d503b3447b141fb70619e21495869918c
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/sea-orm-cli/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/rust/sea-orm-cli/default.nix

diff --git a/pkgs/development/tools/rust/sea-orm-cli/default.nix b/pkgs/development/tools/rust/sea-orm-cli/default.nix
new file mode 100644
index 000000000000..0286c1d292aa
--- /dev/null
+++ b/pkgs/development/tools/rust/sea-orm-cli/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchCrate, openssl, pkg-config, rustPlatform
+, SystemConfiguration }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sea-orm-cli";
+  version = "0.9.1";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-OEsUNicNRfXUctpuVAb/3Raa+x6qeg9Mtx9FtHzBcjw=";
+  };
+
+  cargoSha256 = "sha256-aiUk+3Ppn+AgezNnK7s3AlmFTduH8stg3oxHbbczBE0=";
+
+  cargoBuildFlags = [ "--bin" pname ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://www.sea-ql.org/SeaORM";
+    description =
+      "SeaORM is a relational ORM to help you build web services in Rust with the familiarity of dynamic languages";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ lucperkins ];
+    mainProgram = "sea-orm-cli";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f07807ade1d8..abfee00ab71b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14367,6 +14367,10 @@ with pkgs;
     gputils = null;
   };
 
+  sea-orm-cli = callPackage ../development/tools/rust/sea-orm-cli {
+    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
+  };
+
   seren = callPackage ../applications/networking/instant-messengers/seren { };
 
   serialdv = callPackage ../development/libraries/serialdv {  };
