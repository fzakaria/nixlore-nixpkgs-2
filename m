From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] nixos/test-driver: refactor CHAR_TO_KEY
Date: Sun, 09 Jan 2022 17:35:27 +0000
Message-ID: <154168.patch.a6c52d9eb655@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/a6c52d9eb6553d89379f3d0ca2fe40f74b287646
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 76 ++++++--------------
 1 file changed, 23 insertions(+), 53 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index a41c419ebe6a..160a4606f659 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -10,6 +10,7 @@ import re
 import shlex
 import shutil
 import socket
+import string
 import subprocess
 import sys
 import tempfile
@@ -19,68 +20,37 @@ import time
 from test_driver.logger import rootlog
 
 CHAR_TO_KEY = {
-    "A": "shift-a",
-    "N": "shift-n",
-    "-": "0x0C",
+    '"': "shift-0x28",
+    " ": "spc",
     "_": "shift-0x0C",
-    "B": "shift-b",
-    "O": "shift-o",
-    "=": "0x0D",
-    "+": "shift-0x0D",
-    "C": "shift-c",
-    "P": "shift-p",
-    "[": "0x1A",
-    "{": "shift-0x1A",
-    "D": "shift-d",
-    "Q": "shift-q",
-    "]": "0x1B",
-    "}": "shift-0x1B",
-    "E": "shift-e",
-    "R": "shift-r",
+    "-": "0x0C",
+    ",": "0x33",
     ";": "0x27",
     ":": "shift-0x27",
-    "F": "shift-f",
-    "S": "shift-s",
+    "?": "shift-0x35",
+    ".": "0x34",
     "'": "0x28",
-    '"': "shift-0x28",
-    "G": "shift-g",
-    "T": "shift-t",
-    "`": "0x29",
-    "~": "shift-0x29",
-    "H": "shift-h",
-    "U": "shift-u",
+    "[": "0x1A",
+    "]": "0x1B",
+    "{": "shift-0x1A",
+    "}": "shift-0x1B",
+    "/": "0x35",
     "\\": "0x2B",
-    "|": "shift-0x2B",
-    "I": "shift-i",
-    "V": "shift-v",
-    ",": "0x33",
+    "\n": "ret",
+    "`": "0x29",
     "<": "shift-0x33",
-    "J": "shift-j",
-    "W": "shift-w",
-    ".": "0x34",
+    "=": "0x0D",
     ">": "shift-0x34",
-    "K": "shift-k",
-    "X": "shift-x",
-    "/": "0x35",
-    "?": "shift-0x35",
-    "L": "shift-l",
-    "Y": "shift-y",
-    " ": "spc",
-    "M": "shift-m",
-    "Z": "shift-z",
-    "\n": "ret",
-    "!": "shift-0x02",
-    "@": "shift-0x03",
-    "#": "shift-0x04",
-    "$": "shift-0x05",
-    "%": "shift-0x06",
-    "^": "shift-0x07",
-    "&": "shift-0x08",
-    "*": "shift-0x09",
-    "(": "shift-0x0A",
-    ")": "shift-0x0B",
+    "|": "shift-0x2B",
+    "~": "shift-0x29",
+    # Top row (shift  + '0'-'9', '-', and '='):
+    **{c: f"shift-0x{i:02x}" for i, c in enumerate("!@#$%^&*()_+", start=2)},
+    # Capital letters:
+    **{c.upper(): f"shift-{c}" for c in string.ascii_lowercase},
 }
 
+assert all(len(c) == 1 for c in CHAR_TO_KEY.keys())
+
 
 def make_command(args: list) -> str:
     return " ".join(map(shlex.quote, (map(str, args))))
