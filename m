From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] probe-run: init at v0.1.3
Date: Tue, 08 Sep 2020 23:03:47 +0000
Message-ID: <97481.patch.091071127bd8@nixpkgs.nixlore.dev>
In-Reply-To: <97481@nixpkgs.nixlore.dev>
References: <97481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97481/commits/091071127bd8ddb09204587456cb9f71dde7e36a
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/probe-run/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/rust/probe-run/default.nix

diff --git a/pkgs/development/tools/rust/probe-run/default.nix b/pkgs/development/tools/rust/probe-run/default.nix
new file mode 100644
index 000000000000..d7adaba36ec1
--- /dev/null
+++ b/pkgs/development/tools/rust/probe-run/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, rustPlatform, pkg-config, rustfmt, libusb1 }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "probe-run";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "knurling-rs";
+    repo = "probe-run";
+    rev = "v${version}";
+    sha256 = "0r1asnsslzq0mxhnbwzc3fg6j1i1621p11923yp649lqmz598mcx";
+  };
+
+  nativeBuildInputs = [ pkg-config rustfmt ];
+  buildInputs = [ libusb1 ];
+  cargoSha256 = "14rw1q329r9xs28qyy5qhjmw9v8bjab74gdzslky1di6ynkwizd5";
+
+  meta = with stdenv.lib; {
+    description = "Custom Cargo runner that transparently runs Rust firmware on a remote device";
+    homepage = "https://github.com/knurling-rs/probe-run";
+    license = with licenses; [ mit asl20 ];
+    maintainers = [ maintainers.astro ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 036d4c3d5907..ac69af24e376 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10150,6 +10150,8 @@ in
   pony-corral = callPackage ../development/compilers/ponyc/pony-corral.nix { };
   pony-stable = callPackage ../development/compilers/ponyc/pony-stable.nix { };
 
+  probe-run = callPackage ../development/tools/rust/probe-run { };
+
   qbe = callPackage ../development/compilers/qbe { };
 
   rasm = callPackage ../development/compilers/rasm { };
