From: "Paul Dettorer Hervot" <dettorer@dettorer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.aqt: init at 2.1.63
Date: Mon, 08 May 2023 15:15:48 +0000
Message-ID: <230705.patch.60783ad858f2@nixpkgs.nixlore.dev>
In-Reply-To: <230705@nixpkgs.nixlore.dev>
References: <230705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230705/commits/60783ad858f27bd69f21f9c69dd5c9f3a703894f
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aqt/addon_demo.py          | 78 +++++++++++++++++
 .../python-modules/aqt/default.nix            | 83 +++++++++++++++++++
 pkgs/development/python-modules/aqt/tests.nix | 13 +++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 176 insertions(+)
 create mode 100644 pkgs/development/python-modules/aqt/addon_demo.py
 create mode 100644 pkgs/development/python-modules/aqt/default.nix
 create mode 100644 pkgs/development/python-modules/aqt/tests.nix

diff --git a/pkgs/development/python-modules/aqt/addon_demo.py b/pkgs/development/python-modules/aqt/addon_demo.py
new file mode 100644
index 000000000000..9b27775bbc2d
--- /dev/null
+++ b/pkgs/development/python-modules/aqt/addon_demo.py
@@ -0,0 +1,78 @@
+# -*- coding: utf-8 -*-
+# Copyright: Ankitects Pty Ltd and contributors
+# License: GNU AGPL, version 3 or later; http://www.gnu.org/licenses/agpl.html
+
+# This file was modified by Paul Hervot (not affiliated with Ankitects) on may
+# 8th 2023 to make it pass a mypy check with the intent of using it as a test
+# case for the nixpkgs packaging of aqt, it isn't functional beyond that.
+# original from https://github.com/ankitects/anki-addons/blob/main/demos/av_player/__init__.py
+
+"""
+Some quick examples of audio handling in 2.1.20.
+"""
+
+from typing import Any, Callable, List, Optional, Tuple
+
+#  from anki.sound import AVTag, SoundOrVideoTag
+from aqt import gui_hooks, mw
+from aqt.sound import (
+    MpvManager,
+    SimpleMplayerSlaveModePlayer,
+    SimpleProcessPlayer,
+    SoundOrVideoPlayer,
+    av_player,
+)
+
+# Play files faster in mpv/mplayer
+######################################
+
+
+def set_speed(player: Any, speed: float) -> None:
+    if isinstance(player, MpvManager):
+        player.set_property("speed", speed)
+    elif isinstance(player, SimpleMplayerSlaveModePlayer):
+        player.command("speed_set", speed)
+
+
+# automatically play fast
+
+
+def did_begin_playing(player: Any, _: Any) -> None:
+    # mplayer seems to lose commands sent to it immediately after startup,
+    # so we add a delay for it - an alternate approach would be to adjust
+    # the command line arguments passed to it
+    if mw is None:
+        return
+    if isinstance(player, SimpleMplayerSlaveModePlayer):
+        mw.progress.timer(500, lambda: set_speed(player, 1.25), False)
+    else:
+        set_speed(player, 1.25)
+
+
+gui_hooks.av_player_did_begin_playing.append(did_begin_playing)
+
+# shortcut key to make slower
+
+
+def on_shortcuts_change(state: str, shortcuts: List[Tuple[str, Callable]]) -> None:
+    if state == "review":
+        shortcuts.append(("8", lambda: set_speed(av_player.current_player, 0.75)))
+
+
+gui_hooks.state_shortcuts_will_change.append(on_shortcuts_change)
+
+# Play .ogg files in the external program 'myplayer'
+########################################################
+
+
+class MyPlayer(SimpleProcessPlayer, SoundOrVideoPlayer):
+    args = ["myplayer"]
+
+    #  def rank_for_tag(self, tag: AVTag) -> Optional[int]:
+        #  if isinstance(tag, SoundOrVideoTag) and tag.filename.endswith(".ogg"):
+            #  return 100
+        #  return None
+
+
+if mw is not None:
+    av_player.players.append(MyPlayer(mw.taskman))
diff --git a/pkgs/development/python-modules/aqt/default.nix b/pkgs/development/python-modules/aqt/default.nix
new file mode 100644
index 000000000000..de0814176429
--- /dev/null
+++ b/pkgs/development/python-modules/aqt/default.nix
@@ -0,0 +1,83 @@
+{ lib
+, anki
+, beautifulsoup4
+, buildPythonPackage
+, callPackage
+, fetchPypi
+, flask
+, flask-cors
+, jsonschema
+, pyqt5
+, pyqt5_sip
+, pyqt6
+, pyqt6-sip
+, pyqt6-webengine
+, pyqtwebengine
+, pytestCheckHook
+, pythonOlder
+, requests
+, send2trash
+, setuptools-scm
+, waitress
+}:
+
+buildPythonPackage rec {
+  pname = "aqt";
+  version = "2.1.63";
+  format = "wheel";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit format pname version;
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-GxPKoRRTfNEN7Llo2qcoy9mFK23f+kDxnJmGFH0wdwU=";
+  };
+
+  propagatedBuildInputs = [
+    anki
+    beautifulsoup4
+    flask
+    flask-cors
+    jsonschema
+    pyqt5
+    pyqt5_sip
+    pyqt6
+    pyqt6-sip
+    pyqt6-webengine
+    pyqtwebengine
+    requests
+    send2trash
+    waitress
+  ];
+
+  pythonImportsCheck = [
+    "aqt"
+  ];
+
+  passthru.tests = {
+    # Check that a simple addon that uses this Python module passes a mypy check
+    addon-typecheck = callPackage ./tests.nix {};
+  };
+
+  meta = with lib; {
+    description = "Spaced repetition flashcard program (exported GUI functions)";
+    homepage = "https://apps.ankiweb.net/";
+    longDescription = ''
+      Anki is a program which makes remembering things easy. Because it is a lot
+      more efficient than traditional study methods, you can either greatly
+      decrease your time spent studying, or greatly increase the amount you learn.
+
+      Anyone who needs to remember things in their daily life can benefit from
+      Anki. Since it is content-agnostic and supports images, audio, videos and
+      scientific markup (via LaTeX), the possibilities are endless. For example:
+      learning a language, studying for medical and law exams, memorizing
+      people's names and faces, brushing up on geography, mastering long poems,
+      or even practicing guitar chords!
+    '';
+    license = licenses.agpl3Plus;
+    changelog = "https://changes.ankiweb.net/changes/2.1.60-69.html#changes-in-${builtins.replaceStrings ["."] [""] version}";
+    maintainers = with maintainers; [ Dettorer ];
+  };
+}
diff --git a/pkgs/development/python-modules/aqt/tests.nix b/pkgs/development/python-modules/aqt/tests.nix
new file mode 100644
index 000000000000..ebc30ac596a9
--- /dev/null
+++ b/pkgs/development/python-modules/aqt/tests.nix
@@ -0,0 +1,13 @@
+{ runCommand, aqt, python39 }:
+
+let
+  inherit (aqt) pname version;
+in
+  runCommand "${pname}-tests" {
+    nativeBuildInputs = [ (python39.withPackages (ps: [ ps.aqt ps.mypy ])) ];
+  } ''
+    mypy ${./addon_demo.py}
+    if [ $? -eq 0 ]; then
+      touch $out
+    fi
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd4950fa4615..19df6af2a397 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -616,6 +616,8 @@ self: super: with self; {
 
   aqipy-atmotech = callPackage ../development/python-modules/aqipy-atmotech { };
 
+  aqt = callPackage ../development/python-modules/aqt { };
+
   aqualogic = callPackage ../development/python-modules/aqualogic { };
 
   arabic-reshaper = callPackage ../development/python-modules/arabic-reshaper { };
