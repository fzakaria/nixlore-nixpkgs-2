From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeysnail: update example config
Date: Thu, 24 Mar 2022 13:15:35 +0000
Message-ID: <165610.patch.89fb8fc9bbb4@nixpkgs.nixlore.dev>
In-Reply-To: <165610@nixpkgs.nixlore.dev>
References: <165610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165610/commits/89fb8fc9bbb4a3c14b19d862c865fcc701d83f84
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../X11/xkeysnail/browser-emacs-bindings.py   | 34 +++++++++----------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py b/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py
index 697ad87a1b77..899a176fb0e3 100644
--- a/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py
+++ b/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py
@@ -3,26 +3,24 @@ import re
 from xkeysnail.transform import *
 
 aa = False
-def a_setvar(v):
-    def _setvar():
+def aa_setvar(v):
+    def _aa_setvar():
         transform._mark_set = False
         global aa; aa = v
-    return _setvar
-def a_ifvar():
-    def _ifvar():
+    return _aa_setvar
+def aa_ifvar():
+    def _aa_ifvar():
         transform._mark_set = False
         global aa
-        if aa:
-            aa = False
-            return K("esc")
+        if aa: aa = False; return K("esc")
         return K("enter")
-    return _ifvar
-def a_flipmark():
-    def _flipmark():
+    return _aa_ifvar
+def aa_flipmark():
+    def _aa_flipmark():
         transform._mark_set = not transform._mark_set;
-    return _flipmark
+    return _aa_flipmark
 
-define_keymap(re.compile("Google-chrome|Chromium-browser|Firefox"), {
+define_keymap(re.compile("Google-chrome|Chromium-browser|firefox-default"), {
     K("C-b"): with_mark(K("left")),
     K("C-f"): with_mark(K("right")),
     K("C-p"): with_mark(K("up")),
@@ -41,15 +39,15 @@ define_keymap(re.compile("Google-chrome|Chromium-browser|Firefox"), {
     K("M-backspace"): [K("C-backspace"), set_mark(False)],
 
     K("C-slash"): [K("C-z"), set_mark(False)],
-    K("C-space"): a_flipmark(),
+    K("C-space"): aa_flipmark(),
     K("C-M-space"): with_or_set_mark(K("C-right")),
 
     # K("C-s"): K("F3"),
     # K("C-r"): K("Shift-F3"),
     # K("C-g"): [K("esc"), set_mark(False)]
 
-    K("C-s"): [K("F3"), a_setvar(True)],
-    K("C-r"): [K("Shift-F3"), a_setvar(True)],
-    K("C-g"): [K("esc"), a_setvar(False)],
-    K("enter"): a_ifvar()
+    K("C-s"): [K("F3"), aa_setvar(True)],
+    K("C-r"): [K("Shift-F3"), aa_setvar(True)],
+    K("C-g"): [K("esc"), aa_setvar(False)],
+    K("enter"): aa_ifvar()
 })
