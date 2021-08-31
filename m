From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libspng: init at 0.7.0-rc3
Date: Tue, 31 Aug 2021 08:53:33 +0000
Message-ID: <136274.patch.db9434518c74@nixpkgs.nixlore.dev>
In-Reply-To: <136274@nixpkgs.nixlore.dev>
References: <136274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136274/commits/db9434518c74196f04c8e400b1584b78f826593b
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libspng/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/libspng/default.nix

diff --git a/pkgs/development/libraries/libspng/default.nix b/pkgs/development/libraries/libspng/default.nix
new file mode 100644
index 000000000000..3ca8e2d2904d
--- /dev/null
+++ b/pkgs/development/libraries/libspng/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, stdenv, zlib, ninja, meson, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "libspng";
+  version = "0.7.0-rc3";
+
+  src = fetchFromGitHub {
+    owner = "randy408";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0n91mr06sr34cqq91738251iaw21h5c4jgjpn0kqfx69ywxcl9fj";
+  };
+
+  mesonBuildType = "release";
+
+  outputs = [ "out" "dev" ];
+  outputBin = "dev";
+
+  buildInputs = [ pkg-config zlib ];
+  nativeBuildInputs = [ ninja meson ];
+
+  meta = with lib; {
+    description = "Simple, modern libpng alternative";
+    homepage = "https://github.com/randy408/libspng";
+    license = with licenses; [ bsd2 ];
+    maintainers = with maintainers; [ humancalico ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 122658d0848d..b9d3fc61e0be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17422,6 +17422,8 @@ with pkgs;
 
   libspiro = callPackage ../development/libraries/libspiro {};
 
+  libspng = callPackage ../development/libraries/libspng { };
+
   libssh = callPackage ../development/libraries/libssh { };
 
   libssh2 = callPackage ../development/libraries/libssh2 { };
