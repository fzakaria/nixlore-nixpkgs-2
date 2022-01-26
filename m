From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youki: init
Date: Wed, 26 Jan 2022 02:47:38 +0000
Message-ID: <156799.patch.229587f20709@nixpkgs.nixlore.dev>
In-Reply-To: <156799@nixpkgs.nixlore.dev>
References: <156799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156799/commits/229587f2070916e466e472c798219c21ca73a2e9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/youki/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/virtualization/youki/default.nix

diff --git a/pkgs/applications/virtualization/youki/default.nix b/pkgs/applications/virtualization/youki/default.nix
new file mode 100644
index 000000000000..ed00af5a8cc9
--- /dev/null
+++ b/pkgs/applications/virtualization/youki/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, dbus
+, libseccomp
+, systemd
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "youki";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-iO7vX0xJRZB4c3Tvvx9IWs+oEJQ90mQarJ43EttFYzY=";
+  };
+
+  cargoSha256 = "sha256-oygT0DMDKaJEVeVkEY12T99qgvc0G/z0ZSNWabqOu50=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ dbus libseccomp systemd ];
+
+  preBuild = ''
+    rm .cargo/config
+
+    substituteInPlace crates/youki/Cargo.toml \
+      --replace 'build = "build.rs"' ""
+
+    rm crates/youki/build.rs
+
+    export \
+      VERGEN_BUILD_SEMVER="${version}" \
+      VERGEN_BUILD_TIMESTAMP="$SOURCE_DATE_EPOCH" \
+      VERGEN_GIT_SHA_SHORT="${src.rev}" \
+      VERGEN_GIT_SHA="${src.rev}" \
+      VERGEN_RUSTC_HOST_TRIPLE=""
+  '';
+
+  doCheck = false; # timeout
+
+  meta = with lib; {
+    description = "Container runtime written in Rust";
+    homepage = "https://github.com/containers/youki";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fcc35deceb4a..b184a695a34f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29626,6 +29626,8 @@ with pkgs;
 
   yeahwm = callPackage ../applications/window-managers/yeahwm { };
 
+  youki = callPackage ../applications/virtualization/youki { };
+
   vym = qt5.callPackage ../applications/misc/vym { };
 
   wad = callPackage ../tools/security/wad { };
