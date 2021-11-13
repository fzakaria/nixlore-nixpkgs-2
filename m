From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librsyscall: init at 0.0.1
Date: Sat, 13 Nov 2021 22:35:42 +0000
Message-ID: <145809.patch.c0475f4db400@nixpkgs.nixlore.dev>
In-Reply-To: <145809@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809/commits/c0475f4db400370fd9e0370a4d7c4c381aa8c15d
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/librsyscall/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/librsyscall/default.nix

diff --git a/pkgs/development/libraries/librsyscall/default.nix b/pkgs/development/libraries/librsyscall/default.nix
new file mode 100644
index 000000000000..512bf4d7e433
--- /dev/null
+++ b/pkgs/development/libraries/librsyscall/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, autoreconfHook
+, pkg-config
+, glibc
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "librsyscall";
+  version = "0.0.1";
+  src = fetchFromGitHub {
+    owner = "catern";
+    repo = "rsyscall";
+    rev = "v${version}";
+    sha256 = "1a89gg6aysyymn1wvaxrgf93334cz1y1zarr5nhxg0vjly8v91pg";
+  };
+  sourceRoot = "source/c";
+
+  # librsyscall builds some static bootstrap binaries;
+  # both static and dynamic libraries will be installed, which is fine.
+  dontDisableStatic = true;
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ glibc glibc.static ];
+
+  meta = with lib; {
+    description = "Make syscalls remotely";
+    homepage = "https://github.com/catern/rsyscall";
+    platforms = ["x86_64-linux"];
+    license = licenses.mit;
+    maintainers = with maintainers; [ catern ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35d58301dd8c..5520339cdf08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7216,6 +7216,8 @@ with pkgs;
 
   libraspberrypi = callPackage ../development/libraries/libraspberrypi { };
 
+  librsyscall = callPackage ../development/libraries/librsyscall { };
+
   libsidplayfp = callPackage ../development/libraries/libsidplayfp { };
 
   libspf2 = callPackage ../development/libraries/libspf2 { };
