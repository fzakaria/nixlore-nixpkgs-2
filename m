From: "Krisztian Szabo" <krisztian@deep-impact.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] habitat: 0.90.6 -> 1.6.614
Date: Sat, 26 Nov 2022 13:52:59 +0000
Message-ID: <203070.patch.6cf3af1e5e6b@nixpkgs.nixlore.dev>
In-Reply-To: <203070@nixpkgs.nixlore.dev>
References: <203070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203070/commits/6cf3af1e5e6b88334d53bfe72d1f8cfdf7f2d633
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump version to fix build failure for ZHF (#199919)
---
 .../networking/cluster/habitat/default.nix    | 51 +++++++++++++------
 .../cluster/habitat/patch-network-test.diff   | 13 +++++
 2 files changed, 48 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/habitat/patch-network-test.diff

diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index 88123e212a7e..f4075fd86aa4 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -1,38 +1,57 @@
-{ lib, fetchFromGitHub, rustPlatform, pkg-config
-, libsodium, libarchive, openssl, zeromq }:
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, perl
+, libsodium
+, libarchive
+, openssl
+, zeromq
+, protobuf
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "habitat";
-  # Newer versions required protobuf, which requires some finesse to get to
-  # compile with the vendored protobuf crate.
-  version = "0.90.6";
+  version = "1.6.614";
 
   src = fetchFromGitHub {
     owner = "habitat-sh";
     repo = "habitat";
     rev = version;
-    sha256 = "0rwi0lkmhlq4i8fba3s9nd9ajhz2dqxzkgfp5i8y0rvbfmhmfd6b";
+    sha256 = "17yVH750pNfpBM+3t1IGuZcslyfFeKDZ+9dLbOt8Rs0=";
   };
 
-  cargoSha256 = "1c058sjgd79ps8ahvxp25qyc3a6b2csb41vamrphv9ygai60mng6";
+  cargoSha256 = "14b6sV2QjlEqbDsJwnfbyRVUbeskacq39cSR1blYBrg=";
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libsodium libarchive openssl zeromq ];
+  nativeBuildInputs = [
+    pkg-config
+    perl # used by openssl-sys to configure
+  ];
 
-  cargoBuildFlags = ["--package hab"];
+  buildInputs = [
+    libarchive
+    openssl
+    zeromq
+    protobuf
+  ];
 
-  checkPhase = ''
-    runHook preCheck
-    echo "Running cargo test"
-    cargo test --package hab
-    runHook postCheck
+  preBuild = ''
+    export PROTOC=${protobuf}/bin/protoc
+    export PROTOC_INCLUDE="${protobuf}/include";
   '';
 
+  # Needed to get openssl-sys to use pkg-config.
+  OPENSSL_NO_VENDOR = 1;
+
+  cargoBuildFlags = [ "--package hab" ];
+
+  # the test suite calls out to the public internet and tries to install busybox-static in multiple places
+  doCheck = false;
+
   meta = with lib; {
     description = "An application automation framework";
     homepage = "https://www.habitat.sh";
     license = licenses.asl20;
     maintainers = with maintainers; [ rushmorem ];
-    platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/applications/networking/cluster/habitat/patch-network-test.diff b/pkgs/applications/networking/cluster/habitat/patch-network-test.diff
new file mode 100644
index 000000000000..31fc393bea58
--- /dev/null
+++ b/pkgs/applications/networking/cluster/habitat/patch-network-test.diff
@@ -0,0 +1,13 @@
+diff --git a/components/builder-api-client/src/builder.rs b/components/builder-api-client/src/builder.rs
+index a920bc950..31509f35f 100644
+--- a/components/builder-api-client/src/builder.rs
++++ b/components/builder-api-client/src/builder.rs
+@@ -1621,7 +1621,7 @@ mod tests {
+ 
+     #[tokio::test]
+     async fn package_search() {
+-        let client = BuilderAPIClient::new("http://test.com", "", "", None).expect("valid client");
++        let client = BuilderAPIClient::new("http://localhost", "", "", None).expect("valid client");
+ 
+         let sample_data = vec!["one_a", "one_b", "one_c", "one_d", "one_e", "two_a", "two_b",
+                                "two_c", "two_d", "two_e",];
