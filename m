From: "Joakim Holm" <joakimholm@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaxtomp3: init at 1.3
Date: Sun, 23 Oct 2022 21:14:55 +0000
Message-ID: <197435.patch.9af519bc7613@nixpkgs.nixlore.dev>
In-Reply-To: <197435@nixpkgs.nixlore.dev>
References: <197435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197435/commits/9af519bc7613adac18e3be4735a23daa6cc6e273
X-GitHub-Login: jo1gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/aaxtomp3/default.nix | 38 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/misc/aaxtomp3/default.nix

diff --git a/pkgs/tools/misc/aaxtomp3/default.nix b/pkgs/tools/misc/aaxtomp3/default.nix
new file mode 100644
index 000000000000..653738fdf50e
--- /dev/null
+++ b/pkgs/tools/misc/aaxtomp3/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, pkgs, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "aaxtomp3";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "KrumpetPirate";
+    repo = "AAXtoMP3";
+    rev = "v${version}";
+    sha256 = "sha256-7a9ZVvobWH/gPxa3cFiPL+vlu8h1Dxtcq0trm3HzlQg=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    chmod +x AAXtoMP3 interactiveAAXtoMP3
+    mv AAXtoMP3 interactiveAAXtoMP3 $out/bin
+  '';
+
+  propogatedBuildInputs = with pkgs; [
+    bash
+    ffmpeg
+    lame
+    gnugrep
+    gnused
+    jq
+    mediainfo
+    bc
+  ];
+
+  meta = with lib; {
+    description = "Convert Audible's .aax filetype to MP3, FLAC, M4A, or OPUS";
+    homepage = "https://github.com/KrumpetPirate/AAXtoMP3";
+    license = licenses.wtfpl;
+    maintainers = [ maintainers.jo1gi ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d56fca00178..7c570752f72b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1986,6 +1986,8 @@ with pkgs;
 
   twine = with python3Packages; toPythonApplication twine;
 
+  aaxtomp3 = callPackage ../tools/misc/aaxtomp3 { };
+
   aldo = callPackage ../applications/radio/aldo { };
 
   alglib = callPackage ../development/libraries/alglib { };
