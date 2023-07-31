From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] node-packages/remove-attr.py: also remove from overrides.nix
Date: Mon, 31 Jul 2023 05:47:35 +0000
Message-ID: <246303.patch.71f45b41b0cf@nixpkgs.nixlore.dev>
In-Reply-To: <246303@nixpkgs.nixlore.dev>
References: <246303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246303/commits/71f45b41b0cfdafd869e2ac0f9c2a4286cd4efbf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/remove-attr.py | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/node-packages/remove-attr.py b/pkgs/development/node-packages/remove-attr.py
index 9145f3204179..2b13dcd5ee87 100755
--- a/pkgs/development/node-packages/remove-attr.py
+++ b/pkgs/development/node-packages/remove-attr.py
@@ -49,6 +49,19 @@ def remove(attr):
             if not re.fullmatch(rf'  "?{safe_attr}"? = ".*";\n', line):
                 sys.stdout.write(line)
 
+    with fileinput.input(os.path.join(os.path.dirname(__file__), 'overrides.nix'), inplace=1) as overrides:
+        safe_attr = re.escape(attr)
+        in_attr = False
+        for line in overrides:
+            if in_attr:
+                if re.fullmatch(r'  \}\)?;\n', line):
+                    in_attr = False
+            else:
+                if re.fullmatch(rf'  (?:{safe_attr}|"{safe_attr}") = .* \{{\n', line):
+                    in_attr = True
+                else:
+                    sys.stdout.write(line)
+
 
 if __name__ == '__main__':
     import argparse
