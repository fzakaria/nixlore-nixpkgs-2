From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zabbix: remove manual subprocess check from update script
Date: Mon, 17 Oct 2022 19:06:45 +0000
Message-ID: <196451.patch.19e1965690a5@nixpkgs.nixlore.dev>
In-Reply-To: <196451@nixpkgs.nixlore.dev>
References: <196451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196451/commits/19e1965690a53200dc4249725e5714b6258093b4
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/update.py | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/update.py b/pkgs/servers/monitoring/zabbix/update.py
index 6de0f09912d9..cb43513397c3 100755
--- a/pkgs/servers/monitoring/zabbix/update.py
+++ b/pkgs/servers/monitoring/zabbix/update.py
@@ -12,12 +12,9 @@ from urllib.parse import urljoin
 from urllib.request import urlopen
 
 
-def run(*args, check=True, **kwargs):
+def run(*args, **kwargs):
     print('$', *map(shlex.quote, args), file=sys.stderr)
-    p = subprocess.run(args, **kwargs)
-    if check:
-        p.check_returncode()
-    return p
+    return subprocess.run(args, **kwargs)
 
 
 def respect_numbers(x):
@@ -68,7 +65,7 @@ mapAttrs (_: attrs:
 ) (
   import ./versions.nix (x: x)
 )
-''', stdout=subprocess.PIPE, encoding='utf-8').stdout)
+''', check=True, stdout=subprocess.PIPE, encoding='utf-8').stdout)
 
 for attr, info in info.items():
     if attr == 'latest':
@@ -80,7 +77,7 @@ for attr, info in info.items():
     m = re.search(r'(?<=-).*?(?=\.tar\.[^.]*$)', url)
     version = m[0]
     sha256 = run('nix-prefetch-url', '--type', 'sha256', url,
-                 stdout=subprocess.PIPE, encoding='utf-8').stdout.strip()
+                 check=True, stdout=subprocess.PIPE, encoding='utf-8').stdout.strip()
 
     replace(info, version=version)
     replace(info, sha256=sha256)
@@ -102,4 +99,4 @@ for attr, info in info.items():
 
     run('git', 'commit',
         '-m', 'zabbix: %s -> %s' % (info['version']['value'], version),
-        'versions.nix', check=False)
+        'versions.nix')
