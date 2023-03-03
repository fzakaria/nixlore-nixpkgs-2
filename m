From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] microsoft-edge: override default.nix file silently
Date: Fri, 03 Mar 2023 19:51:28 +0000
Message-ID: <219395.patch.6db4d235b4d8@nixpkgs.nixlore.dev>
In-Reply-To: <219395@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395/commits/6db4d235b4d8e8a245e3a6b08810eba1b1059e67
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/update.py     | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
index 118825fd181f..c5a80d7e608e 100755
--- a/pkgs/applications/networking/browsers/microsoft-edge/update.py
+++ b/pkgs/applications/networking/browsers/microsoft-edge/update.py
@@ -61,18 +61,6 @@ def write_expression():
     latest = latest_packages(packages())
     channel_strs = nix_expressions(latest)
     nix_expr = '{\n' + textwrap.indent('\n'.join(channel_strs), '  ') + '\n}'
-
-    print(textwrap.dedent(
-        '''
-        This script will update the default.nix file with the following contents:
-        {}\n
-        Are you sure you want to continue [y/N]?
-        '''
-    ).format(nix_expr))
-    response = input('> ')
-    if response.lower() != 'y':
-        print('Aborting')
-        exit(1)
     with open('default.nix', 'w') as f:
         f.write(nix_expr)
 
