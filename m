From: "Xavier Detant" <1016863+FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] pythonPackages.manim-voiceover: init at version 0.3.0
Date: Tue, 21 Feb 2023 17:55:03 +0000
Message-ID: <217532.patch.7170c495c1eb@nixpkgs.nixlore.dev>
In-Reply-To: <217532@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532/commits/7170c495c1eb11bcfb1bdee53454aeac8e7cfa2f
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User still have to add following dependencies to their environment :
sox gst_all_1.gstreamer intltool gobject-introspection gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
---
 .../manim-voiceover/default.nix               | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/manim-voiceover/default.nix

diff --git a/pkgs/development/python-modules/manim-voiceover/default.nix b/pkgs/development/python-modules/manim-voiceover/default.nix
new file mode 100644
index 000000000000..79917019195f
--- /dev/null
+++ b/pkgs/development/python-modules/manim-voiceover/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, poetry-core
+, manim
+, mutagen
+, pydub
+, humanhash3
+, sox
+, pip
+, python-dotenv
+, gtts
+, pynput
+, pyaudio
+, playsound
+, stable-ts
+, pygobject3
+, gst_all_1
+, wrapGAppsHook
+, intltool
+, ffmpeg
+, pkgs
+}:
+
+buildPythonPackage rec {
+  pname = "manim-voiceover";
+  format = "pyproject";
+  version = "0.3.0";
+  disabled = pythonOlder "3.7";
+
+
+  src = fetchFromGitHub {
+    owner  = "ManimCommunity";
+    repo = "manim-voiceover";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-ugR435frhpleyzHG6cbKnTTyqRVpRKPBLkaZQ+E8Cwo=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+    wrapGAppsHook
+    ffmpeg
+    pkgs.sox
+  ];
+
+  passthru.optional-dependencies = {
+    gtts = [ gtts ];
+    recorder = [ pyaudio pynput playsound ];
+    transcribe = [ stable-ts ];
+  };
+
+  propagatedBuildInputs = [
+    manim
+    mutagen
+    pydub
+    humanhash3
+    python-dotenv
+    sox
+    pygobject3
+    intltool
+    pip
+  ];
+
+  # no real test
+  doCheck = false;
+
+  pythonImportsCheck = [ "manim_voiceover" ];
+
+  meta = with lib; {
+    description = "Manim plugin for all things voiceover";
+    homepage = "https://voiceover.manim.community";
+    license = licenses.mit;
+    maintainers = with maintainers; [ FaustXVI ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa4f1ce1cc8f..6d07307e221d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6769,6 +6769,8 @@ self: super: with self; {
 
   manhole = callPackage ../development/python-modules/manhole { };
 
+  manim-voiceover = callPackage ../development/python-modules/manim-voiceover { };
+
   manimpango = callPackage ../development/python-modules/manimpango {
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
   };
