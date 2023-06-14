From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] treewide: remove no longer required OPENSSL_NO_VENDOR env
Date: Wed, 14 Jun 2023 23:33:33 +0000
Message-ID: <237849.patch.72dfce04b8a8@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/72dfce04b8a80f9f8170a392e0b30552ba74b2ee
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/nearcore/default.nix            | 2 --
 pkgs/applications/blockchains/snarkos/default.nix             | 2 --
 pkgs/applications/blockchains/solana/default.nix              | 3 ---
 pkgs/applications/editors/lapce/default.nix                   | 3 ---
 pkgs/applications/graphics/artem/default.nix                  | 2 --
 pkgs/applications/misc/tickrs/default.nix                     | 4 ----
 pkgs/applications/networking/cluster/habitat/default.nix      | 1 -
 pkgs/applications/science/logic/elan/default.nix              | 1 -
 pkgs/applications/version-management/git-trim/default.nix     | 2 --
 pkgs/applications/version-management/gitoxide/default.nix     | 3 ---
 pkgs/applications/version-management/gitui/default.nix        | 3 ---
 pkgs/applications/version-management/jujutsu/default.nix      | 3 ---
 pkgs/applications/video/dmlive/default.nix                    | 2 --
 pkgs/applications/virtualization/cloud-hypervisor/default.nix | 2 --
 pkgs/development/tools/build-managers/moon/default.nix        | 1 -
 pkgs/development/tools/database/prisma-engines/default.nix    | 3 ---
 pkgs/development/tools/railway/default.nix                    | 2 --
 pkgs/development/tools/rust/cargo-semver-checks/default.nix   | 3 ---
 pkgs/development/tools/rye/default.nix                        | 4 ----
 pkgs/development/tools/sentry-cli/default.nix                 | 3 ---
 pkgs/development/tools/squawk/default.nix                     | 2 --
 pkgs/development/tools/wasm-pack/default.nix                  | 3 ---
 pkgs/development/tools/wrangler_1/default.nix                 | 2 --
 pkgs/servers/krill/default.nix                                | 3 ---
 pkgs/servers/networking/rustus/default.nix                    | 2 --
 pkgs/servers/search/qdrant/default.nix                        | 3 ---
 pkgs/servers/sql/materialize/default.nix                      | 3 ---
 pkgs/servers/teleport/generic.nix                             | 2 --
 pkgs/tools/filesystems/garage/default.nix                     | 2 --
 pkgs/tools/misc/fw/default.nix                                | 1 -
 pkgs/tools/misc/rust-motd/default.nix                         | 2 --
 pkgs/tools/misc/tremor-rs/default.nix                         | 3 ---
 pkgs/tools/misc/websocat/default.nix                          | 3 ---
 pkgs/tools/networking/findomain/default.nix                   | 4 ----
 pkgs/tools/networking/termscp/default.nix                     | 3 ---
 pkgs/tools/networking/xh/default.nix                          | 3 ---
 pkgs/tools/security/feroxbuster/default.nix                   | 2 --
 pkgs/tools/security/noseyparker/default.nix                   | 2 --
 pkgs/tools/text/mdbook-linkcheck/default.nix                  | 2 --
 39 files changed, 96 deletions(-)

diff --git a/pkgs/applications/blockchains/nearcore/default.nix b/pkgs/applications/blockchains/nearcore/default.nix
index b58c6bddafa0..ba0982409731 100644
--- a/pkgs/applications/blockchains/nearcore/default.nix
+++ b/pkgs/applications/blockchains/nearcore/default.nix
@@ -28,8 +28,6 @@ rustPlatform.buildRustPackage rec {
   CARGO_PROFILE_RELEASE_LTO = "fat";
   NEAR_RELEASE_BUILD = "release";
 
-  OPENSSL_NO_VENDOR = 1; # we want to link to OpenSSL provided by Nix
-
   # don't build SDK samples that require wasm-enabled rust
   buildAndTestSubdir = "neard";
   doCheck = false; # needs network
diff --git a/pkgs/applications/blockchains/snarkos/default.nix b/pkgs/applications/blockchains/snarkos/default.nix
index fe8b24b6ca22..ce67e29c9455 100644
--- a/pkgs/applications/blockchains/snarkos/default.nix
+++ b/pkgs/applications/blockchains/snarkos/default.nix
@@ -25,8 +25,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = lib.optionals stdenv.isLinux [ pkg-config rustPlatform.bindgenHook ];
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
   OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
   OPENSSL_DIR="${lib.getDev openssl}";
 
diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
index 698bc697d697..c4875631b0ab 100644
--- a/pkgs/applications/blockchains/solana/default.nix
+++ b/pkgs/applications/blockchains/solana/default.nix
@@ -94,9 +94,6 @@ rustPlatform.buildRustPackage rec {
   CPPFLAGS=lib.optionals stdenv.isDarwin "-isystem ${lib.getDev libcxx}/include/c++/v1";
   LDFLAGS=lib.optionals stdenv.isDarwin "-L${lib.getLib libcxx}/lib";
 
-  # If set, always finds OpenSSL in the system, even if the vendored feature is enabled.
-  OPENSSL_NO_VENDOR = 1;
-
   meta = with lib; {
     description = "Web-Scale Blockchain for fast, secure, scalable, decentralized apps and marketplaces. ";
     homepage = "https://solana.com";
diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index 01ae7308ee06..0ba7607dc0ab 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -93,9 +93,6 @@ rustPlatform.buildRustPackage rec {
     gobject-introspection
   ];
 
-  # Get openssl-sys to use pkg-config
-  OPENSSL_NO_VENDOR = 1;
-
   buildInputs = [
     glib
     gtk3
diff --git a/pkgs/applications/graphics/artem/default.nix b/pkgs/applications/graphics/artem/default.nix
index f03489ef4eb8..0a266d60887a 100644
--- a/pkgs/applications/graphics/artem/default.nix
+++ b/pkgs/applications/graphics/artem/default.nix
@@ -23,8 +23,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ openssl ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   checkFlags = [
     # require internet access
     "--skip=arguments::input::url_input"
diff --git a/pkgs/applications/misc/tickrs/default.nix b/pkgs/applications/misc/tickrs/default.nix
index dcddaab34d7b..b29a92760804 100644
--- a/pkgs/applications/misc/tickrs/default.nix
+++ b/pkgs/applications/misc/tickrs/default.nix
@@ -32,10 +32,6 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
-  env = {
-    OPENSSL_NO_VENDOR = true;
-  };
-
   meta = with lib; {
     description = "Realtime ticker data in your terminal";
     homepage = "https://github.com/tarkah/tickrs";
diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index 1ff968fc4e6a..6451df7ef4b8 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -49,7 +49,6 @@ rustPlatform.buildRustPackage rec {
   cargoTestFlags = cargoBuildFlags;
 
   env = {
-    OPENSSL_NO_VENDOR = true;
     SODIUM_USE_PKG_CONFIG = true;
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   };
diff --git a/pkgs/applications/science/logic/elan/default.nix b/pkgs/applications/science/logic/elan/default.nix
index 7600ecf7bacd..b509f4861529 100644
--- a/pkgs/applications/science/logic/elan/default.nix
+++ b/pkgs/applications/science/logic/elan/default.nix
@@ -16,7 +16,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
 
-  OPENSSL_NO_VENDOR = 1;
   buildInputs = [ curl zlib openssl ]
     ++ lib.optional stdenv.isDarwin libiconv;
 
diff --git a/pkgs/applications/version-management/git-trim/default.nix b/pkgs/applications/version-management/git-trim/default.nix
index 7e90b6e38035..be85e478d5ab 100644
--- a/pkgs/applications/version-management/git-trim/default.nix
+++ b/pkgs/applications/version-management/git-trim/default.nix
@@ -32,8 +32,6 @@ rustPlatform.buildRustPackage rec {
     })
   ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl libgit2 ]
diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
index 040595c0e188..11813969ed0b 100644
--- a/pkgs/applications/version-management/gitoxide/default.nix
+++ b/pkgs/applications/version-management/gitoxide/default.nix
@@ -29,9 +29,6 @@ rustPlatform.buildRustPackage rec {
     then [ libiconv Security SystemConfiguration ]
     else [ openssl ]);
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   meta = with lib; {
     description = "A command-line application for interacting with git repositories";
     homepage = "https://github.com/Byron/gitoxide";
diff --git a/pkgs/applications/version-management/gitui/default.nix b/pkgs/applications/version-management/gitui/default.nix
index a161fb2c6b1b..69db9ae4657d 100644
--- a/pkgs/applications/version-management/gitui/default.nix
+++ b/pkgs/applications/version-management/gitui/default.nix
@@ -29,9 +29,6 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional stdenv.isLinux xclip
     ++ lib.optionals stdenv.isDarwin [ libiconv Security AppKit ];
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   # The cargo config overrides linkers for some targets, breaking the build
   # on e.g. `aarch64-linux`. These overrides are not required in the Nix
   # environment: delete them.
diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
index 36c67568020c..dce4d57749af 100644
--- a/pkgs/applications/version-management/jujutsu/default.nix
+++ b/pkgs/applications/version-management/jujutsu/default.nix
@@ -26,9 +26,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-PydDgXp47KUSLvAQgfO+09lrzTnBjzGd+zA5f/jZfRc=";
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
index 3aeb775f80c1..19589e494ec2 100644
--- a/pkgs/applications/video/dmlive/default.nix
+++ b/pkgs/applications/video/dmlive/default.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-0zOwqxD3WX/4e19ywpghdfoGmh2KC+70HbTSYkVHzUA=";
 
-  OPENSSL_NO_VENDOR = true;
-
   nativeBuildInputs = [ pkg-config makeWrapper ];
   buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;
 
diff --git a/pkgs/applications/virtualization/cloud-hypervisor/default.nix b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
index 7cd3e00f3d33..83d841dc7bbd 100644
--- a/pkgs/applications/virtualization/cloud-hypervisor/default.nix
+++ b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
@@ -31,8 +31,6 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ] ++ lib.optional stdenv.isAarch64 dtc;
 
-  OPENSSL_NO_VENDOR = true;
-
   # Integration tests require root.
   cargoTestFlags = [ "--bins" ];
 
diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
index 6e77d6d26a30..16e4f5c274a5 100644
--- a/pkgs/development/tools/build-managers/moon/default.nix
+++ b/pkgs/development/tools/build-managers/moon/default.nix
@@ -22,7 +22,6 @@ rustPlatform.buildRustPackage rec {
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
-    OPENSSL_NO_VENDOR = 1;
   };
 
   buildInputs = [ openssl ] ++
diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
index 6f1a8e91a956..3a27dc1fddc3 100644
--- a/pkgs/development/tools/database/prisma-engines/default.nix
+++ b/pkgs/development/tools/database/prisma-engines/default.nix
@@ -23,9 +23,6 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-NJQvu+EREF40u5P3i8h2yGYC1vM6Q8xEXX9WyOnJkBM=";
   };
 
-  # Use system openssl.
-  OPENSSL_NO_VENDOR = 1;
-
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
diff --git a/pkgs/development/tools/railway/default.nix b/pkgs/development/tools/railway/default.nix
index c6a6e1b38784..b11dc9fc20a8 100644
--- a/pkgs/development/tools/railway/default.nix
+++ b/pkgs/development/tools/railway/default.nix
@@ -19,8 +19,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   meta = with lib; {
     mainProgram = "railway";
     description = "Railway.app CLI";
diff --git a/pkgs/development/tools/rust/cargo-semver-checks/default.nix b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
index d6c000405acb..0341b1e6fd5f 100644
--- a/pkgs/development/tools/rust/cargo-semver-checks/default.nix
+++ b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
@@ -53,9 +53,6 @@ rustPlatform.buildRustPackage rec {
     scripts/regenerate_test_rustdocs.sh
   '';
 
-  # use system openssl
-  OPENSSL_NO_VENDOR = true;
-
   meta = with lib; {
     description = "A tool to scan your Rust crate for semver violations";
     homepage = "https://github.com/obi1kenobi/cargo-semver-checks";
diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
index 7d1eb3c59714..189158a0b066 100644
--- a/pkgs/development/tools/rye/default.nix
+++ b/pkgs/development/tools/rye/default.nix
@@ -28,10 +28,6 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-  };
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/development/tools/sentry-cli/default.nix b/pkgs/development/tools/sentry-cli/default.nix
index 519aefd496d8..0a5d3e5fd2dc 100644
--- a/pkgs/development/tools/sentry-cli/default.nix
+++ b/pkgs/development/tools/sentry-cli/default.nix
@@ -19,9 +19,6 @@ rustPlatform.buildRustPackage rec {
   };
   doCheck = false;
 
-  # Needed to get openssl-sys to use pkgconfig.
-  OPENSSL_NO_VENDOR = 1;
-
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/development/tools/squawk/default.nix b/pkgs/development/tools/squawk/default.nix
index 15072d956884..44eb2b3fec0e 100644
--- a/pkgs/development/tools/squawk/default.nix
+++ b/pkgs/development/tools/squawk/default.nix
@@ -35,8 +35,6 @@ rustPlatform.buildRustPackage rec {
     Security
   ]);
 
-  OPENSSL_NO_VENDOR = 1;
-
   LIBPG_QUERY_PATH = libpg_query;
 
   meta = with lib; {
diff --git a/pkgs/development/tools/wasm-pack/default.nix b/pkgs/development/tools/wasm-pack/default.nix
index 060b75ed2914..bc024de94c07 100644
--- a/pkgs/development/tools/wasm-pack/default.nix
+++ b/pkgs/development/tools/wasm-pack/default.nix
@@ -29,9 +29,6 @@ rustPlatform.buildRustPackage rec {
     libressl
   ] ++ lib.optionals stdenv.isDarwin [ curl Security ];
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   # Most tests rely on external resources and build artifacts.
   # Disabling check here to work with build sandboxing.
   doCheck = false;
diff --git a/pkgs/development/tools/wrangler_1/default.nix b/pkgs/development/tools/wrangler_1/default.nix
index 44bd00cf69aa..5d97f61cd1ce 100644
--- a/pkgs/development/tools/wrangler_1/default.nix
+++ b/pkgs/development/tools/wrangler_1/default.nix
@@ -18,8 +18,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ curl CoreFoundation CoreServices Security libiconv ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   # tries to use "/homeless-shelter" and fails
   doCheck = false;
 
diff --git a/pkgs/servers/krill/default.nix b/pkgs/servers/krill/default.nix
index 46619bc960fd..f514886cdb14 100644
--- a/pkgs/servers/krill/default.nix
+++ b/pkgs/servers/krill/default.nix
@@ -23,9 +23,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;
   nativeBuildInputs = [ pkg-config ];
 
-  # Needed to get openssl-sys to use pkgconfig.
-  OPENSSL_NO_VENDOR = 1;
-
   meta = with lib; {
     description = "RPKI Certificate Authority and Publication Server written in Rust";
     longDescription = ''
diff --git a/pkgs/servers/networking/rustus/default.nix b/pkgs/servers/networking/rustus/default.nix
index 6506143c592e..544b481171e4 100644
--- a/pkgs/servers/networking/rustus/default.nix
+++ b/pkgs/servers/networking/rustus/default.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-ueZIKFnXuhQ4MHZX2e5yJXOyKuzhWOIBJbTbvoeV3m8=";
 
-  env.OPENSSL_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/servers/search/qdrant/default.nix b/pkgs/servers/search/qdrant/default.nix
index 075f46eb065f..0d1354f29c2d 100644
--- a/pkgs/servers/search/qdrant/default.nix
+++ b/pkgs/servers/search/qdrant/default.nix
@@ -34,9 +34,6 @@ rustPlatform.buildRustPackage rec {
       --replace "linker = \"aarch64-linux-gnu-gcc\"" ""
   '';
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
 
   nativeBuildInputs = [ protobuf rustPlatform.bindgenHook pkg-config ];
diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
index 5c39af8c1ce5..481f0fd6ed24 100644
--- a/pkgs/servers/sql/materialize/default.nix
+++ b/pkgs/servers/sql/materialize/default.nix
@@ -72,9 +72,6 @@ rustPlatform.buildRustPackage rec {
     # Provides the mig command used by the krb5-src build script
     ++ lib.optional stdenv.isDarwin bootstrap_cmds;
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ libiconv DiskArbitration Foundation ];
 
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 8ff61ce862b6..5cfc57a0cc83 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -51,8 +51,6 @@ let
     # buildRustPackage sets strictDeps = true;
     nativeCheckInputs = buildInputs;
 
-    OPENSSL_NO_VENDOR = "1";
-
     postInstall = ''
       mkdir -p $out/include
       cp ${buildAndTestSubdir}/librdprs.h $out/include/
diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 4eb488b2d025..c783e2275d3a 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -25,8 +25,6 @@ let
       cacert
     ];
 
-    OPENSSL_NO_VENDOR = true;
-
     # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v0.8.2/nix/compile.nix#L192-L198
     # on version changes for checking if changes are required here
     buildFeatures = [
diff --git a/pkgs/tools/misc/fw/default.nix b/pkgs/tools/misc/fw/default.nix
index c3cdc8289965..1308a4202790 100644
--- a/pkgs/tools/misc/fw/default.nix
+++ b/pkgs/tools/misc/fw/default.nix
@@ -27,7 +27,6 @@ rustPlatform.buildRustPackage rec {
     Security
   ];
 
-  OPENSSL_NO_VENDOR = 1;
   USER = "nixbld";
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/rust-motd/default.nix b/pkgs/tools/misc/rust-motd/default.nix
index 7d2125a1e1ee..8970b15c4a6f 100644
--- a/pkgs/tools/misc/rust-motd/default.nix
+++ b/pkgs/tools/misc/rust-motd/default.nix
@@ -30,8 +30,6 @@ rustPlatform.buildRustPackage rec {
     Security
   ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   meta = with lib; {
     description = "Beautiful, useful MOTD generation with zero runtime dependencies";
     homepage = "https://github.com/rust-motd/rust-motd";
diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
index 71899299e2d7..0253735c9501 100644
--- a/pkgs/tools/misc/tremor-rs/default.nix
+++ b/pkgs/tools/misc/tremor-rs/default.nix
@@ -56,9 +56,6 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/tremor completions zsh)
   '';
 
-  # OPENSSL_NO_VENDOR - If set, always find OpenSSL in the system, even if the vendored feature is enabled.
-  OPENSSL_NO_VENDOR = 1;
-
   # needed for internal protobuf c wrapper library
   PROTOC = "${protobuf}/bin/protoc";
   PROTOC_INCLUDE = "${protobuf}/include";
diff --git a/pkgs/tools/misc/websocat/default.nix b/pkgs/tools/misc/websocat/default.nix
index e2024f623ba9..cae00c99f8fe 100644
--- a/pkgs/tools/misc/websocat/default.nix
+++ b/pkgs/tools/misc/websocat/default.nix
@@ -20,9 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = [ "ssl" ];
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR=1;
-
   # The wrapping is required so that the "sh-c" option of websocat works even
   # if sh is not in the PATH (as can happen, for instance, when websocat is
   # started as a systemd service).
diff --git a/pkgs/tools/networking/findomain/default.nix b/pkgs/tools/networking/findomain/default.nix
index b4c549e09cba..d0a6a14621ab 100644
--- a/pkgs/tools/networking/findomain/default.nix
+++ b/pkgs/tools/networking/findomain/default.nix
@@ -40,10 +40,6 @@ rustPlatform.buildRustPackage rec {
     Security
   ];
 
-  env = {
-    OPENSSL_NO_VENDOR = true;
-  };
-
   postInstall = ''
     installManPage findomain.1
   '';
diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index e0f0a46bdf5a..746edbf66a9d 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -38,9 +38,6 @@ rustPlatform.buildRustPackage rec {
     Security
   ];
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
     "-framework" "AppKit"
   ]);
diff --git a/pkgs/tools/networking/xh/default.nix b/pkgs/tools/networking/xh/default.nix
index 06cda8490021..e2ca793384ab 100644
--- a/pkgs/tools/networking/xh/default.nix
+++ b/pkgs/tools/networking/xh/default.nix
@@ -29,9 +29,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals withNativeTls
     (if stdenv.isDarwin then [ Security ] else [ openssl ]);
 
-  # Get openssl-sys to use pkg-config
-  OPENSSL_NO_VENDOR = 1;
-
   postInstall = ''
     installShellCompletion \
       completions/xh.{bash,fish} \
diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
index 09f14d6799a4..d58676482e50 100644
--- a/pkgs/tools/security/feroxbuster/default.nix
+++ b/pkgs/tools/security/feroxbuster/default.nix
@@ -25,8 +25,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-rPFj53KQkucz1/yAr6U2nk6gTdxcBxyRHVqGeawBYZU=";
 
-  OPENSSL_NO_VENDOR = true;
-
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/tools/security/noseyparker/default.nix b/pkgs/tools/security/noseyparker/default.nix
index e5f47569fbc8..4a7e15cfe2a3 100644
--- a/pkgs/tools/security/noseyparker/default.nix
+++ b/pkgs/tools/security/noseyparker/default.nix
@@ -36,8 +36,6 @@ rustPlatform.buildRustPackage rec {
     hyperscan
   ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   meta = with lib; {
     description = "Find secrets and sensitive information in textual data";
     homepage = "https://github.com/praetorian-inc/noseyparker";
diff --git a/pkgs/tools/text/mdbook-linkcheck/default.nix b/pkgs/tools/text/mdbook-linkcheck/default.nix
index 0d2533eba48d..89f914bde513 100644
--- a/pkgs/tools/text/mdbook-linkcheck/default.nix
+++ b/pkgs/tools/text/mdbook-linkcheck/default.nix
@@ -18,8 +18,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = lib.optionals (!stdenv.isDarwin) [ pkg-config ];
 
-  OPENSSL_NO_VENDOR = 1;
-
   doCheck = false; # tries to access network to test broken web link functionality
 
   passthru.tests.version = testers.testVersion { package = mdbook-linkcheck; };
