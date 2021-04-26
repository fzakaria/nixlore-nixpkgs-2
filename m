From: =?utf-8?q?Alu=C3=ADsio_Augusto_Silva_Gon=C3=A7alves?= <aluisio@aasg.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r128gain: add unfree derivation to download test files
Date: Mon, 26 Apr 2021 21:12:58 +0000
Message-ID: <120788.patch.2a8a16dc08c2@nixpkgs.nixlore.dev>
In-Reply-To: <120788@nixpkgs.nixlore.dev>
References: <120788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120788/commits/2a8a16dc08c279657441459623ff17cc0d802633
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r128gain downloads unredistributable media files during testing.  After
multiple attempts to ease the testing workflow for it, I've settled on
providing an unfree derivation that gets built when the user explicitly
enables the check phase.
---
 pkgs/applications/audio/r128gain/default.nix  | 10 ++-
 .../audio/r128gain/test-files.nix             | 78 +++++++++++++++++++
 2 files changed, 85 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/audio/r128gain/test-files.nix

diff --git a/pkgs/applications/audio/r128gain/default.nix b/pkgs/applications/audio/r128gain/default.nix
index 96053d08d00f..5e93ad3a733a 100644
--- a/pkgs/applications/audio/r128gain/default.nix
+++ b/pkgs/applications/audio/r128gain/default.nix
@@ -1,4 +1,5 @@
 { lib
+, callPackage
 , fetchFromGitHub
 , genericUpdater
 , substituteAll
@@ -6,6 +7,7 @@
 , ffmpeg
 , python3Packages
 , sox
+, doCheck ? false
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -29,9 +31,11 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [ crcmod ffmpeg-python mutagen tqdm ];
   checkInputs = with python3Packages; [ requests sox ];
 
-  # Testing downloads media files for testing, which requires the
-  # sandbox to be disabled.
-  doCheck = false;
+  # The tests require unredistributable media files, so they're not run
+  # by default.  Maintainers can override `doCheck` to toggle testing on
+  # locally (provided building non-free packages is enabled).
+  inherit doCheck;
+  TEST_DL_CACHE_DIR = if doCheck then callPackage ./test-files.nix { } else null;
 
   passthru = {
     updateScript = genericUpdater {
diff --git a/pkgs/applications/audio/r128gain/test-files.nix b/pkgs/applications/audio/r128gain/test-files.nix
new file mode 100644
index 000000000000..a8c5c867578b
--- /dev/null
+++ b/pkgs/applications/audio/r128gain/test-files.nix
@@ -0,0 +1,78 @@
+{ stdenvNoCC, lib, fetchurl, symlinkJoin }:
+let
+  inherit (builtins) baseNameOf;
+  inherit (lib) concatMapStrings imap0;
+
+  files = [
+    {
+      url = "https://upload.wikimedia.org/wikipedia/en/0/09/Opeth_-_Deliverance.ogg";
+      hash = "sha256-8YejxLVznB7HMxpljOnnLeHtWgtHvt90EWKf15ns318=";
+    }
+    {
+      name = "ehren-paper_lights-64.opus";
+      url = "https://www.dropbox.com/s/xlp1goezxovlgl4/ehren-paper_lights-64.opus?dl=1";
+      hash = "sha256-JdLGp1rNEL8KKjzW+JrflDw3h8R488wI2F4gtSvzz6I=";
+    }
+    {
+      url = "http://www.largesound.com/ashborytour/sound/brobob.mp3";
+      hash = "sha256-4mTxxnBCssGasC7bM0GK0kBiTdtawoD8bN2v7L+bQAM=";
+    }
+    {
+      name = "Death%20Star.mp3";
+      url = "https://www.dropbox.com/s/bdm7wyqaj3ij8ci/Death%20Star.mp3?dl=1";
+      hash = "sha256-GyJenUtB7dZ9HJyMJdSK8I8qjJBy/UQnA9ZP30TXyVA=";
+    }
+    {
+      url = "https://auphonic.com/media/audio-examples/01.auphonic-demo-unprocessed.m4a";
+      hash = "sha256-AoPg9VdjAesutoDAQsiY5vuXwbOe4Izfw1k8E3ExeZ8=";
+    }
+    {
+      url = "http://helpguide.sony.net/high-res/sample1/v1/data/Sample_HisokanaMizugame_88_2kHz24bit.flac.zip";
+      hash = "sha256-w/UseJCRn3+/65557naWPoUQaVTtibXqQT/YP18KqeM=";
+    }
+    {
+      url = "https://github.com/desbma/r128gain/files/3006101/snippet_with_high_true_peak.zip";
+      hash = "sha256-g7z1wr9vFu6FkzRHUz2VzW0/Oivb2nBudhtXZK/t/iM=";
+    }
+    {
+      name = "04-There%27s%20No%20Other%20Way.mp3";
+      url = "https://www.dropbox.com/s/hnkmioxwu56dgs0/04-There%27s%20No%20Other%20Way.mp3?dl=1";
+      hash = "sha256-uIHTk405nwjN1wggZD4XDLoFY22LyJnjc9sE5wecxQw=";
+    }
+  ];
+
+  srcs = imap0
+    (i: args: fetchurl (args // {
+      # Massaging the URLs into a name Nix accepts takes some effort
+      # that wouldn't help people looking at their /nix/store, so we
+      # just generate a deterministic (and descriptive) name.
+      name = "r128gain-test-file-${toString i}";
+      passthru.realName = args.name or (baseNameOf args.url);
+    }))
+    files;
+in
+stdenvNoCC.mkDerivation {
+  pname = "r128gain-test-cache";
+  version = "1.0.3";
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    ${concatMapStrings (src: ''
+    install -m644 ${src} $out/${src.realName}
+    '') srcs}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Test files for r128gain";
+    homepage = "https://github.com/desbma/r128gain";
+    license = licenses.unfree;
+    maintainers = [ maintainers.AluisioASG ];
+    platforms = platforms.all;
+  };
+}
