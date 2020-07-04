From: "Dominik Honnef" <dominik@honnef.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatmp3: init at 3.8
Date: Sat, 04 Jul 2020 21:20:27 +0000
Message-ID: <92296.patch.6329518af371@nixpkgs.nixlore.dev>
In-Reply-To: <92296@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296/commits/6329518af37151d6ba3a6726ac8b25262e513f9c
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/whatmp3/default.nix | 41 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/audio/whatmp3/default.nix

diff --git a/pkgs/applications/audio/whatmp3/default.nix b/pkgs/applications/audio/whatmp3/default.nix
new file mode 100644
index 000000000000..500298677a09
--- /dev/null
+++ b/pkgs/applications/audio/whatmp3/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, flac, lame, vorbis-tools, vorbisgain, mktorrent, makeWrapper, python3, mp3gain, aacgain, sox }:
+
+stdenv.mkDerivation rec {
+  pname = "whatmp3";
+  version = "3.8";
+  src = fetchFromGitHub {
+    rev = "v3.8";
+    owner = "RecursiveForest";
+    repo = "whatmp3";
+    sha256 = "0vqczxdk90sdld0yxgc1kknlyszmb4ys1bhr53n39nbhgwssh1df";
+  };
+
+  buildInputs = [ python3 ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace config.mk --replace /usr/local $out
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/whatmp3 \
+      --prefix PATH ":" "${stdenv.lib.makeBinPath [
+        flac
+        lame
+        vorbis-tools
+        vorbisgain
+        mktorrent
+        mp3gain
+        aacgain
+        sox
+      ]}"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "whatmp3 transcodes audio files and creates torrents for them";
+    homepage = "https://github.com/RecursiveForest/whatmp3";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dominikh ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 078d5f6517dc..0cf61ca40d79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22992,6 +22992,8 @@ in
 
   weston = callPackage ../applications/window-managers/weston { pipewire = pipewire_0_2; };
 
+  whatmp3 = callPackage ../applications/audio/whatmp3 {};
+
   whitebox-tools = callPackage ../applications/gis/whitebox-tools {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
