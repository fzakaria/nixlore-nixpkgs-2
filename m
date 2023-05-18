From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libremidi: init at unstable-2023-05-05
Date: Thu, 18 May 2023 09:01:30 +0000
Message-ID: <232578.patch.abc55e615af2@nixpkgs.nixlore.dev>
In-Reply-To: <232578@nixpkgs.nixlore.dev>
References: <232578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232578/commits/abc55e615af2a60391131196dbe95dffc101b39a
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libremidi/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/libremidi/default.nix

diff --git a/pkgs/development/libraries/libremidi/default.nix b/pkgs/development/libraries/libremidi/default.nix
new file mode 100644
index 000000000000..63a7f0ce5287
--- /dev/null
+++ b/pkgs/development/libraries/libremidi/default.nix
@@ -0,0 +1,44 @@
+{ alsa-lib
+, cmake
+, CoreAudio
+, CoreFoundation
+, CoreMIDI
+, CoreServices
+, fetchFromGitHub
+, lib
+, stdenv
+}:
+
+stdenv.mkDerivation {
+  pname = "libremidi";
+  version = "unstable-2023-05-05";
+
+  src = fetchFromGitHub {
+    owner = "jcelerier";
+    repo = "libremidi";
+    rev = "cd2e52d59c8ecc97d751619072c4f4271fa82455";
+    hash = "sha256-CydoCprxqDl5FXjtgT+AckaRTqQAlCDwwrnPDK17A6o=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = lib.optional stdenv.isLinux alsa-lib
+    ++ lib.optionals stdenv.isDarwin [
+    CoreAudio
+    CoreFoundation
+    CoreMIDI
+    CoreServices
+  ];
+
+  postInstall = ''
+    cp -r $src/include $out
+  '';
+
+  meta = {
+    description = "A modern C++ MIDI real-time & file I/O library";
+    homepage = "https://github.com/jcelerier/libremidi";
+    maintainers = [ lib.maintainers.paveloom ];
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68bed0c68649..35d4f2d0bebf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22000,6 +22000,14 @@ with pkgs;
 
   librem = callPackage ../development/libraries/librem { };
 
+  libremidi = callPackage ../development/libraries/libremidi {
+      inherit (darwin.apple_sdk.frameworks)
+        CoreAudio
+        CoreFoundation
+        CoreMIDI
+        CoreServices;
+  };
+
   librelp = callPackage ../development/libraries/librelp { };
 
   librepo = callPackage ../tools/package-management/librepo {
