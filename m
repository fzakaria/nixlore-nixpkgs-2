From: =?utf-8?q?Bj=C3=B8rnar_Hausken?= <bjornar.hausken@groupm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatterino7: init at 7.4.5
Date: Mon, 11 Sep 2023 21:06:45 +0000
Message-ID: <254627.patch.46d1609ad4f6@nixpkgs.nixlore.dev>
In-Reply-To: <254627@nixpkgs.nixlore.dev>
References: <254627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254627/commits/46d1609ad4f6cb8bb2402ac8970f92b1682a206d
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chatterino7/default.nix                   | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/chatterino7/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/chatterino7/default.nix b/pkgs/applications/networking/instant-messengers/chatterino7/default.nix
new file mode 100644
index 000000000000..139fe9ec4d0a
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/chatterino7/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, cmake, pkg-config, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qtimageformats, qttools, boost, openssl, wrapQtAppsHook, libsecret }:
+
+stdenv.mkDerivation rec {
+  pname = "chatterino7";
+  version = "7.4.5";
+  src = fetchFromGitHub {
+    owner = "SevenTV";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-wLiGnNVr1n6LX6bzjqUrk99K981Kz2Mqc2ydU94t4l0=";
+    fetchSubmodules = true;
+  };
+  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
+  buildInputs = [ qtbase qtsvg qtmultimedia qtimageformats qttools boost openssl libsecret ];
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir -p "$out/Applications"
+    mv bin/chatterino.app "$out/Applications/"
+  '' + ''
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    cp $src/resources/icon.png $out/share/icons/hicolor/256x256/apps/chatterino.png
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "A chat client for Twitch chat with 7tv integration";
+    longDescription = ''
+      Chatterino is a chat client for Twitch chat. Chatterino7 is a fork of Chatterino 2.
+      This fork mainly contains features that aren't accepted into Chatterino 2, most notably 7TV subscriber features.
+    '';
+    homepage = "https://github.com/SevenTV/chatterino7";
+    changelog = "https://github.com/SevenTV/chatterino7/blob/chatterino7/CHANGELOG.md";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ hauskens ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c950100c03ba..68810bd05398 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36670,6 +36670,10 @@ with pkgs;
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };
 
+  chatterino7 = libsForQt5.callPackage ../applications/networking/instant-messengers/chatterino7 {
+    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
+  };
+
   weston = callPackage ../applications/window-managers/weston { };
 
   wgnord = callPackage ../applications/networking/wgnord/default.nix { };
