From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.ninja: export BIN_DIR constant
Date: Sun, 13 Aug 2023 04:00:33 +0000
Message-ID: <248826.patch.6506716f4619@nixpkgs.nixlore.dev>
In-Reply-To: <248826@nixpkgs.nixlore.dev>
References: <248826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248826/commits/6506716f46197c5050ca7ebeb557392d5574715f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ninja/stub/ninja/__init__.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ninja/stub/ninja/__init__.py b/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
index d85e4b6dab34..fcf70f10ba31 100644
--- a/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
+++ b/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
@@ -2,8 +2,10 @@ import os
 import subprocess
 import sys
 
+BIN_DIR = '@BIN_DIR@'
+
 def _program(name, args):
-    return subprocess.call([os.path.join('@BIN_DIR@', name)] + args, close_fds=False)
+    return subprocess.call([os.path.join(BIN_DIR, name)] + args, close_fds=False)
 
 def ninja():
     raise SystemExit(_program('ninja', sys.argv[1:]))
