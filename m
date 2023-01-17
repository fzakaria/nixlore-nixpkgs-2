From: "IGI-111" <igi-111@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fuelup: init at 0.16.0
Date: Tue, 17 Jan 2023 20:23:30 +0000
Message-ID: <211282.patch.e3889a17deb2@nixpkgs.nixlore.dev>
In-Reply-To: <211282@nixpkgs.nixlore.dev>
References: <211282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211282/commits/e3889a17deb2b1fb22ad6d1c72039d81ba3ef612
X-GitHub-Login: IGI-111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works very similary to rustup so I'm using the same patching
technique to make sure all the binaries it downloads are properly
elfpatch-ed, and add symlinks to let it proxy binary invocations.
---
 .../0001-dynamically-patchelf-binaries.patch  | 32 +++++++++
 .../development/tools/fuel/fuelup/default.nix | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/tools/fuel/fuelup/0001-dynamically-patchelf-binaries.patch
 create mode 100644 pkgs/development/tools/fuel/fuelup/default.nix

diff --git a/pkgs/development/tools/fuel/fuelup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/fuel/fuelup/0001-dynamically-patchelf-binaries.patch
new file mode 100644
index 000000000000..5c7b35f1bbf9
--- /dev/null
+++ b/pkgs/development/tools/fuel/fuelup/0001-dynamically-patchelf-binaries.patch
@@ -0,0 +1,32 @@
+:100644 100644 9198f1a 0000000 M	src/download.rs
+
+diff --git a/src/download.rs b/src/download.rs
+index 9198f1a..3553cc0 100644
+--- a/src/download.rs
++++ b/src/download.rs
+@@ -309,7 +309,8 @@ pub fn unpack_bins(dir: &Path, dst_dir: &Path) -> Result<Vec<PathBuf>> {
+                 if dst_bin_file.exists() {
+                     fs::remove_file(&dst_bin_file)?;
+                 }
+-                fs::copy(bin_file.path(), dst_bin_file)?;
++                fs::copy(bin_file.path(), &dst_bin_file)?;
++                nix_patchelf(&dst_bin_file);
+                 downloaded.push(dst_dir.join(bin_file_name));
+             }
+ 
+@@ -320,6 +321,15 @@ pub fn unpack_bins(dir: &Path, dst_dir: &Path) -> Result<Vec<PathBuf>> {
+     Ok(downloaded)
+ }
+ 
++fn nix_patchelf(path: &Path) {
++    ::std::process::Command::new("@patchelf@/bin/patchelf")
++        .arg("--set-interpreter")
++        .arg("@dynamicLinker@")
++        .arg(path)
++        .output()
++        .unwrap();
++}
++
+ #[cfg(test)]
+ mod tests {
+     use super::*;
diff --git a/pkgs/development/tools/fuel/fuelup/default.nix b/pkgs/development/tools/fuel/fuelup/default.nix
new file mode 100644
index 000000000000..bd237fca7b58
--- /dev/null
+++ b/pkgs/development/tools/fuel/fuelup/default.nix
@@ -0,0 +1,71 @@
+{ stdenv, lib, runCommand, patchelf, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "fuelup";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "FuelLabs";
+    repo = "fuelup";
+    rev = "v${version}";
+    sha256 = "sha256-scvBallzXumYQqzyP8U5yd68pd33IleEFJaGt6YTJVQ=";
+  };
+
+  cargoSha256 = "sha256-bd3FHpB453oYgpu3mkh5CU1h1zcll+wm6VnJ8NO2XzM=";
+
+  nativeBuildInputs = [ ];
+
+  buildInputs = [ ];
+
+  buildFeatures = [ ];
+
+  checkFeatures = [ ];
+
+  patches = lib.optionals stdenv.isLinux [
+    (runCommand "0001-dynamically-patchelf-binaries.patch" {
+      CC = stdenv.cc;
+      patchelf = patchelf;
+    } ''
+      export dynamicLinker=$(cat $CC/nix-support/dynamic-linker)
+      substitute ${./0001-dynamically-patchelf-binaries.patch} $out \
+        --subst-var patchelf \
+        --subst-var dynamicLinker
+    '')
+  ];
+
+  doCheck = !stdenv.isAarch64 && !stdenv.isDarwin;
+
+  postInstall = ''
+    pushd $out/bin
+    binlinks=(
+      forc forc-explore forc-lsp fuel-core forc-deploy
+      forc-fmt forc-run fuel-indexer forc-doc forc-index
+      forc-wallet
+    )
+    for link in ''${binlinks[@]}; do
+      ln -s fuelup $link
+    done
+    popd
+  '';
+
+  preCheck = ''
+    # some tests need a valid home
+    export HOME=$(mktemp -d)
+  '';
+
+  checkFlags = [
+    # some tests use the network, disable them
+    "--skip=fuelup_check"
+    "--skip=fuelup_component_add"
+    "--skip=fuelup_component_add_with_version"
+    "--skip=fuelup_self_update"
+  ];
+
+  meta = with lib; {
+    description = "The Fuel toolchain manager";
+    homepage = "https://fuellabs.github.io/fuelup/latest";
+    license = licenses.asl20;
+    maintainers = [ maintainers.IGI-111 ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcab4ef11f61..09a6d426a378 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19468,6 +19468,8 @@ with pkgs;
 
   fribidi = callPackage ../development/libraries/fribidi { };
 
+  fuelup = callPackage ../development/tools/fuel/fuelup { };
+
   funambol = callPackage ../development/libraries/funambol { };
 
   galer = callPackage ../tools/security/galer { };
