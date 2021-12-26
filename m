From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.pydub: patch ffmpeg paths
Date: Sun, 26 Dec 2021 00:33:14 +0000
Message-ID: <152160.patch.390d8eeeb4fc@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/390d8eeeb4fcb828be5ee1ce292aa9099cc6d473
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows pydub to find ffmpeg at runtime.
---
 .../python-modules/pydub/default.nix          | 18 +++++--
 .../python-modules/pydub/ffmpeg-path.patch    | 50 +++++++++++++++++++
 2 files changed, 63 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/pydub/ffmpeg-path.patch

diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
index 3adf54281b77..995f152f7381 100644
--- a/pkgs/development/python-modules/pydub/default.nix
+++ b/pkgs/development/python-modules/pydub/default.nix
@@ -3,8 +3,11 @@
 , buildPythonPackage
 , fetchFromGitHub
 
-# tests
+# patch
+, substituteAll
 , ffmpeg-full
+
+# tests
 , python
 }:
 
@@ -21,16 +24,21 @@ buildPythonPackage rec {
     sha256 = "0xskllq66wqndjfmvp58k26cv3w480sqsil6ifwp4gghir7hqc8m";
   };
 
+  patches = [
+    (substituteAll {
+      src = ./ffmpeg-path.patch;
+      ffmpeg = ffmpeg-full + "/bin/ffmpeg";
+      ffprobe = ffmpeg-full + "/bin/ffprobe";
+      ffplay = ffmpeg-full + "/bin/ffplay";
+    })
+  ];
+
   pythonImportsCheck = [
     "pydub"
     "pydub.audio_segment"
     "pydub.playback"
   ];
 
-  checkInputs = [
-    ffmpeg-full
-  ];
-
   checkPhase = ''
     ${python.interpreter} test/test.py
   '';
diff --git a/pkgs/development/python-modules/pydub/ffmpeg-path.patch b/pkgs/development/python-modules/pydub/ffmpeg-path.patch
new file mode 100644
index 000000000000..1e2e4ef05d44
--- /dev/null
+++ b/pkgs/development/python-modules/pydub/ffmpeg-path.patch
@@ -0,0 +1,50 @@
+diff --git a/pydub/utils.py b/pydub/utils.py
+index 740c500..ad820eb 100644
+--- a/pydub/utils.py
++++ b/pydub/utils.py
+@@ -161,42 +161,21 @@ def get_encoder_name():
+     """
+     Return enconder default application for system, either avconv or ffmpeg
+     """
+-    if which("avconv"):
+-        return "avconv"
+-    elif which("ffmpeg"):
+-        return "ffmpeg"
+-    else:
+-        # should raise exception
+-        warn("Couldn't find ffmpeg or avconv - defaulting to ffmpeg, but may not work", RuntimeWarning)
+-        return "ffmpeg"
++    return "@ffmpeg@"
+ 
+ 
+ def get_player_name():
+     """
+     Return enconder default application for system, either avconv or ffmpeg
+     """
+-    if which("avplay"):
+-        return "avplay"
+-    elif which("ffplay"):
+-        return "ffplay"
+-    else:
+-        # should raise exception
+-        warn("Couldn't find ffplay or avplay - defaulting to ffplay, but may not work", RuntimeWarning)
+-        return "ffplay"
++    return "@ffplay@"
+ 
+ 
+ def get_prober_name():
+     """
+     Return probe application, either avconv or ffmpeg
+     """
+-    if which("avprobe"):
+-        return "avprobe"
+-    elif which("ffprobe"):
+-        return "ffprobe"
+-    else:
+-        # should raise exception
+-        warn("Couldn't find ffprobe or avprobe - defaulting to ffprobe, but may not work", RuntimeWarning)
+-        return "ffprobe"
++    return "@ffprobe@"
+ 
+ 
+ def fsdecode(filename):
