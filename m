From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] microsoft-edge: Make update script produces correct indentations
Date: Fri, 03 Mar 2023 19:51:25 +0000
Message-ID: <219395.patch.953592ae7e4f@nixpkgs.nixlore.dev>
In-Reply-To: <219395@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395/commits/953592ae7e4ffe3d9402e2044060b56121bb7ca8
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/microsoft-edge/update.py         | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
index 75d7e1cd265d..c8456065e581 100755
--- a/pkgs/applications/networking/browsers/microsoft-edge/update.py
+++ b/pkgs/applications/networking/browsers/microsoft-edge/update.py
@@ -1,9 +1,10 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i python3 -p python3Packages.packaging python3Packages.debian
 
-from urllib import request
-import gzip
 import base64
+import gzip
+import textwrap
+from urllib import request
 
 from debian.deb822 import Packages
 from debian.debian_support import Version
@@ -44,27 +45,31 @@ def nix_expressions(latest):
         sri = 'sha256-' + \
             base64.b64encode(bytes.fromhex(package['SHA256'])).decode('ascii')
 
-        channel_strs.append(f'''
-    {channel} = import ./browser.nix {{
-      channel = "{channel}";
-      version = "{version}";
-      revision = "{revision}";
-      sha256 = "{sri}";
-    }};''')
+        channel_str = textwrap.dedent(
+            f'''\
+            {channel} = import ./browser.nix {{
+              channel = "{channel}";
+              version = "{version}";
+              revision = "{revision}";
+              sha256 = "{sri}";
+            }};'''
+        )
+        channel_strs.append(channel_str)
     return channel_strs
 
 
 def write_expression():
     latest = latest_packages(packages())
     channel_strs = nix_expressions(latest)
-    nix_expr = f'''{{{''.join(channel_strs)}
-  }}'''
+    nix_expr = '{\n' + textwrap.indent('\n'.join(channel_strs), '  ') + '\n}'
 
-    print(f'''
-This script will update the default.nix file with the following contents:
-{nix_expr}\n
-Are you sure you want to continue [y/N]?
-  ''')
+    print(textwrap.dedent(
+        '''
+        This script will update the default.nix file with the following contents:
+        {}\n
+        Are you sure you want to continue [y/N]?
+        '''
+    ).format(nix_expr))
     response = input('> ')
     if response.lower() != 'y':
         print('Aborting')
