From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libutp: init at unstable-2018-05-15
Date: Sun, 01 Aug 2021 13:38:54 +0000
Message-ID: <132315.patch.066c3fd007b0@nixpkgs.nixlore.dev>
In-Reply-To: <132315@nixpkgs.nixlore.dev>
References: <132315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132315/commits/066c3fd007b0e513b5af07ca7fc43e16419dba6d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/libutp/default.nix

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
new file mode 100644
index 000000000000..25cae35dd2c5
--- /dev/null
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libutp";
+  version = "unstable-2018-05-15";
+
+  src = fetchFromGitHub {
+    owner = "bittorrent";
+    repo = pname;
+    rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
+    sha256 = "0yaiqksimnhwh14kmsq4kcyq6662b4ask36ni6p5n14dbyq1h2s6";
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib $out/include/libutp
+    cp libutp.a libutp.so $out/lib/
+    cp *.h $out/include/libutp/
+  '';
+
+  meta = with lib; {
+    description = "uTorrent Transport Protocol library";
+    homepage = "https://github.com/bittorrent/libutp";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63c64bb3e3bd..16caac2f6356 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17293,6 +17293,8 @@ in
 
   libutempter = callPackage ../development/libraries/libutempter { };
 
+  libutp = callPackage ../development/libraries/libutp { };
+
   libuldaq = callPackage ../development/libraries/libuldaq { };
 
   libunwind =
