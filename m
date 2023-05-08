From: "Paul Dettorer Hervot" <dettorer@dettorer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.anki: init at 2.1.63
Date: Mon, 08 May 2023 15:15:47 +0000
Message-ID: <230705.patch.2c22b388f775@nixpkgs.nixlore.dev>
In-Reply-To: <230705@nixpkgs.nixlore.dev>
References: <230705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230705/commits/2c22b388f77527e0304ae56102212138cce557d6
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anki/addon_demo.py         | 37 ++++++++++
 .../python-modules/anki/default.nix           | 73 +++++++++++++++++++
 .../development/python-modules/anki/tests.nix | 13 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/anki/addon_demo.py
 create mode 100644 pkgs/development/python-modules/anki/default.nix
 create mode 100644 pkgs/development/python-modules/anki/tests.nix

diff --git a/pkgs/development/python-modules/anki/addon_demo.py b/pkgs/development/python-modules/anki/addon_demo.py
new file mode 100644
index 000000000000..c01a21dab245
--- /dev/null
+++ b/pkgs/development/python-modules/anki/addon_demo.py
@@ -0,0 +1,37 @@
+# Copyright: Ankitects Pty Ltd and contributors
+# License: GNU AGPL, version 3 or later; http://www.gnu.org/licenses/agpl.html
+
+# This file was modified by Paul Hervot (not affiliated with Ankitects) on may
+# 8th 2023 to make it pass a mypy check with the intent of using it as a test
+# case for the nixpkgs packaging of aqt, it isn't functional beyond that.
+# Original from https://github.com/ankitects/anki-addons/blob/main/demos/card_did_render/__init__.py
+
+"""
+An example of how you can transform the rendered card content in Anki 2.1.20.
+"""
+
+from typing import Tuple
+
+# explicit collection import to avoid a circular dependency when importing hooks
+import anki.collection
+
+from anki import hooks
+from anki.template import TemplateRenderContext, TemplateRenderOutput
+
+
+def on_card_did_render(output: TemplateRenderOutput, context: TemplateRenderContext):
+    # let's uppercase the characters of the front text
+    output.question_text = output.question_text.upper()
+
+    # if the note is tagged "easy", show the answer in green
+    # otherwise, in red
+    if context.note().has_tag("easy"):
+        colour = "green"
+    else:
+        colour = "red"
+
+    output.answer_text += f"<style>.card {{ color: {colour}; }}</style>"
+
+
+# register our function to be called when the hook fires
+hooks.card_did_render.append(on_card_did_render)
diff --git a/pkgs/development/python-modules/anki/default.nix b/pkgs/development/python-modules/anki/default.nix
new file mode 100644
index 000000000000..a0ffe3282af0
--- /dev/null
+++ b/pkgs/development/python-modules/anki/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, beautifulsoup4
+, buildPythonPackage
+, callPackage
+, decorator
+, distro
+, fetchPypi
+, markdown
+, orjson
+, protobuf
+, pytestCheckHook
+, pythonOlder
+, requests
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "anki";
+  version = "2.1.63";
+  format = "wheel";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit format pname version;
+    dist = "cp39";
+    python = "cp39";
+    abi = "abi3";
+    # TODO: also available for windows (amd64), manylinux_2_31 (aarch64) and
+    # macosx (10.13 for and x86_64 and 11.0 for arm64)
+    platform = "manylinux_2_28_x86_64";
+    hash = "sha256-7Hi5Os/GoOX93uKvRQfo3WP1tjZ2BnmrkB4yLWHaPYw=";
+  };
+
+  propagatedBuildInputs = [
+    beautifulsoup4
+    decorator
+    distro
+    markdown
+    orjson
+    protobuf
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "anki"
+  ];
+
+  passthru.tests = {
+    # Check that a simple addon that uses this Python module passes a mypy check
+    addon-typecheck = callPackage ./tests.nix {};
+  };
+
+  meta = with lib; {
+    description = "Spaced repetition flashcard program (exported backend functions)";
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
diff --git a/pkgs/development/python-modules/anki/tests.nix b/pkgs/development/python-modules/anki/tests.nix
new file mode 100644
index 000000000000..b4ddc4d809ef
--- /dev/null
+++ b/pkgs/development/python-modules/anki/tests.nix
@@ -0,0 +1,13 @@
+{ runCommand, anki, python39 }:
+
+let
+  inherit (anki) pname version;
+in
+  runCommand "${pname}-tests" {
+    nativeBuildInputs = [ (python39.withPackages (ps: [ ps.anki ps.mypy ])) ];
+  } ''
+    mypy ${./addon_demo.py}
+    if [ $? -eq 0 ]; then
+      touch $out
+    fi
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45d17225dffd..cd4950fa4615 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -514,6 +514,8 @@ self: super: with self; {
 
   aniso8601 = callPackage ../development/python-modules/aniso8601 { };
 
+  anki = callPackage ../development/python-modules/anki { };
+
   annexremote = callPackage ../development/python-modules/annexremote { };
 
   annotated-types = callPackage ../development/python-modules/annotated-types { };
