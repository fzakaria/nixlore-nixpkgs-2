From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauri-mobile: init at unstable-2023-04-25
Date: Tue, 25 Apr 2023 18:49:02 +0000
Message-ID: <228178.patch.12ed3a5d3de0@nixpkgs.nixlore.dev>
In-Reply-To: <228178@nixpkgs.nixlore.dev>
References: <228178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228178/commits/12ed3a5d3de0d7d136dc8d5acecac5010579ec3e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/tauri-mobile/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/rust/tauri-mobile/default.nix

diff --git a/pkgs/development/tools/rust/tauri-mobile/default.nix b/pkgs/development/tools/rust/tauri-mobile/default.nix
new file mode 100644
index 000000000000..3ccc1c186ce5
--- /dev/null
+++ b/pkgs/development/tools/rust/tauri-mobile/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, openssl
+, git
+, darwin
+, makeWrapper
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices;
+  pname = "tauri-mobile";
+  version = "unstable-2023-04-25";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+  src = fetchFromGitHub {
+    owner = "tauri-apps";
+    repo = pname;
+    rev = "c2abaf54135bf65b1165a38d3b1d84e8d57f5d6c";
+    sha256 = "sha256-WHyiswe64tkNhhgmHquv9YPLQAU1yTJ/KglTqEPBcOM=";
+  };
+
+  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
+  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
+  # sourceRoot = "source/tooling/cli";
+
+  cargoHash = "sha256-Kc1BikwUYSpPShRtAPbHCdfVzo6zwjiO3QeqRkO+WhY=";
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ CoreServices ];
+  nativeBuildInputs = [ pkg-config git makeWrapper ];
+
+  preInstall = ''
+    mkdir -p $out/share/
+    # the directory created in the build process is .tauri-mobile, a hidden directory
+    shopt -s dotglob
+    for temp_dir in $HOME/*; do
+      cp -R $temp_dir $out/share
+    done
+  '';
+
+  meta = with lib; {
+    description = "Rust on mobile made easy! ";
+    homepage = "https://tauri.app/";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd7511a3980e..c936794323c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16229,6 +16229,7 @@ with pkgs;
   cargo-unused-features = callPackage ../development/tools/rust/cargo-unused-features { };
 
   cargo-tauri = callPackage ../development/tools/rust/cargo-tauri { };
+  tauri-mobile = callPackage ../development/tools/rust/tauri-mobile { };
 
   cargo-valgrind = callPackage ../development/tools/rust/cargo-valgrind { };
   cargo-vet = callPackage ../development/tools/rust/cargo-vet {
