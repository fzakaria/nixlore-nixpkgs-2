From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tracy: init at 0.6.3
Date: Mon, 01 Jun 2020 09:22:33 +0000
Message-ID: <89292.patch.9154d11040b7@nixpkgs.nixlore.dev>
In-Reply-To: <89292@nixpkgs.nixlore.dev>
References: <89292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89292/commits/9154d11040b7afeb71989f028bf99435b9341d0c
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tracy/default.nix | 38 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/tracy/default.nix

diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
new file mode 100644
index 000000000000..aeb843665299
--- /dev/null
+++ b/pkgs/development/tools/tracy/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, darwin, fetchFromGitHub, tbb, gtk2, glfw, pkgconfig, freetype}:
+stdenv.mkDerivation rec {
+  name    = "tracy-${version}";
+  version = "0.6.3";
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs =
+    [glfw]
+    ++ lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Carbon
+                                      darwin.apple_sdk.frameworks.AppKit
+                                      freetype ]
+    ++ lib.optionals stdenv.isLinux [gtk2 tbb];
+
+  CFLAGS = lib.optionalString stdenv.isLinux "-ltbb"
+             + lib.optionalString stdenv.cc.isClang "-faligned-allocation";
+  buildPhase = ''
+    make -C profiler/build/unix/ CFLAGS="$CFLAGS" release
+    make -C import-chrome/build/unix/ CFLAGS="$CFLAGS" release
+  '';
+
+  installPhase = ''
+    install -D ./profiler/build/unix/Tracy-release $out/bin/Tracy
+    install -D ./import-chrome/build/unix/import-chrome-release $out/bin/import-chrome
+  '';
+  src = fetchFromGitHub {
+    owner = "wolfpld";
+    repo = "tracy";
+    rev = "v${version}";
+    sha256 = "0pgq8h5gq141zq1k4cgj6cp74kh4zqbp7h4wh29q4grjb04yy06i";
+  };
+  meta = with stdenv.lib; {
+    description = "A real time, nanosecond resolution, remote telemetry frame profiler for games and other applications.";
+    homepage = "https://github.com/wolfpld/tracy";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mpickering ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e84f95243ed..962d1fe0d3ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3140,6 +3140,8 @@ in
 
   tracker-miners = callPackage ../development/libraries/tracker-miners { };
 
+  tracy = callPackage ../development/tools/tracy { };
+
   tridactyl-native = callPackage ../tools/networking/tridactyl-native { };
 
   trompeloeil = callPackage ../development/libraries/trompeloeil { };
