From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rkvm: init at ...
Date: Sun, 03 Jan 2021 07:18:48 +0000
Message-ID: <108288.patch.64155acbd1b4@nixpkgs.nixlore.dev>
In-Reply-To: <108288@nixpkgs.nixlore.dev>
References: <108288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108288/commits/64155acbd1b43b4abdab92ba5d104e4df7a4ef85
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rkvm/default.nix | 31 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/misc/rkvm/default.nix

diff --git a/pkgs/applications/misc/rkvm/default.nix b/pkgs/applications/misc/rkvm/default.nix
new file mode 100644
index 000000000000..6e7914eca934
--- /dev/null
+++ b/pkgs/applications/misc/rkvm/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, rustPlatform, fetchFromGitHub
+, pkg-config, libevdev, openssl, llvmPackages_latest, linuxHeaders }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rkvm-unstable";
+  version = "ec404c69";
+
+  src = fetchFromGitHub {
+    owner = "htrefil";
+    repo = "rkvm";
+    rev = "ec404c69b38f7feff5103f898612734ee8d7ee95";
+    sha256 = "sha256-YZXHbZ71EsSyAtTenQ4rgp1fJbatkk7BW4Cmr/RpyXc=";
+  };
+
+  cargoSha256 = "sha256-/VNnqKSPqAYXS312GaTtpl5j0uOHLfUX8u7LuEDhUTg=";
+
+  postPatch = ''
+    sed -i 's|.clang_arg("-I/usr/include/libevdev-1.0/")|.clang_arg("-I${libevdev}/include/libevdev-1.0").clang_arg("-I${linuxHeaders}/include")|g' ./input/build.rs
+  '';
+
+  nativeBuildInputs = [ pkg-config openssl llvmPackages_latest.libclang ];
+  LIBCLANG_PATH = "${llvmPackages_latest.libclang}/lib";
+  buildInputs = [ libevdev openssl linuxHeaders ];
+
+  meta = with stdenv.lib; {
+    description = "Virtual KVM switch for Linux machines";
+    homepage = "https://github.com/htrefil/rkvm";
+    license = licenses.mit;
+    maintainers = [ maintainers.colemickens ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29ba8ed4c38b..dfd6cca9f5a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2596,6 +2596,8 @@ in
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
+  rkvm = callPackage ../applications/misc/rkvm { };
+
   ryujinx = callPackage ../misc/emulators/ryujinx { };
 
   scour = with python3Packages; toPythonApplication scour;
