From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] node-packages/remove-attr.py: also remove from main-programs.nix
Date: Sun, 30 Jul 2023 06:59:33 +0000
Message-ID: <246155.patch.d2e312867f5b@nixpkgs.nixlore.dev>
In-Reply-To: <246155@nixpkgs.nixlore.dev>
References: <246155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246155/commits/d2e312867f5ba4c229271857b63c3d1c76690301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/remove-attr.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/node-packages/remove-attr.py b/pkgs/development/node-packages/remove-attr.py
index 6ab93e64ffe0..9145f3204179 100755
--- a/pkgs/development/node-packages/remove-attr.py
+++ b/pkgs/development/node-packages/remove-attr.py
@@ -43,6 +43,12 @@ def remove(attr):
                 else:
                     sys.stdout.write(line)
 
+    with fileinput.input(os.path.join(os.path.dirname(__file__), 'main-programs.nix'), inplace=1) as main_programs:
+        safe_attr = re.escape(attr)
+        for line in main_programs:
+            if not re.fullmatch(rf'  "?{safe_attr}"? = ".*";\n', line):
+                sys.stdout.write(line)
+
 
 if __name__ == '__main__':
     import argparse
