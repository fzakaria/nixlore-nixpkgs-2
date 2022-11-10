From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tic80: init at 1.0.2164
Date: Thu, 10 Nov 2022 22:39:18 +0000
Message-ID: <200597.patch.38333c3ca224@nixpkgs.nixlore.dev>
In-Reply-To: <200597@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597/commits/38333c3ca22448a208de1924b3683031f62a5caa
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tic80/default.nix | 60 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/tools/tic80/default.nix

diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
new file mode 100644
index 000000000000..38d16715775c
--- /dev/null
+++ b/pkgs/development/tools/tic80/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ruby
+, xcbuild
+, AVFoundation
+, AudioUnit
+, Cocoa
+, CoreAudio
+, CoreServices
+, ForceFeedback
+, OpenGL
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tic-80";
+
+  version = "1.0.2164";
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    # Ruby support!
+    ruby
+  ] ++ lib.optional stdenv.isDarwin ([
+    xcbuild
+  ] ++ [
+    AVFoundation
+    AudioUnit
+    Cocoa
+    CoreAudio
+    CoreServices
+    ForceFeedback
+    OpenGL
+  ]);
+
+  postInstall =
+    if stdenv.isDarwin then ''
+      cp -r bin $out/
+    '' else "";
+
+  src = fetchFromGitHub {
+    owner = "nesbox";
+    repo = "TIC-80";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "SnaAhdYoblxKlzTSyfcnvY6u7X6aIJIYWZAXtL2IIXc=";
+  };
+
+  meta = with lib; {
+    description = "TIC-80 is a free and open source fantasy computer for making, playing and sharing tiny games.";
+    homepage = "https://tic80.com";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ef2108e841f..e6449d2b541c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32181,6 +32181,10 @@ with pkgs;
 
   thunderbolt = callPackage ../os-specific/linux/thunderbolt {};
 
+  tic80 = callPackage ../development/tools/tic80 {
+    inherit (darwin.apple_sdk.frameworks) AVFoundation AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
+  };
+
   ticpp = callPackage ../development/libraries/ticpp { };
 
   ticker = callPackage ../applications/misc/ticker { };
