From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zabbix: add update script
Date: Mon, 17 Oct 2022 19:06:44 +0000
Message-ID: <196451.patch.88283d4b1572@nixpkgs.nixlore.dev>
In-Reply-To: <196451@nixpkgs.nixlore.dev>
References: <196451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196451/commits/88283d4b157298cd1d81555961c4975e842e5eaa
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent.nix  |   2 +
 pkgs/servers/monitoring/zabbix/agent2.nix |   2 +
 pkgs/servers/monitoring/zabbix/proxy.nix  |   2 +
 pkgs/servers/monitoring/zabbix/server.nix |   2 +
 pkgs/servers/monitoring/zabbix/update.py  | 105 ++++++++++++++++++++++
 pkgs/servers/monitoring/zabbix/web.nix    |   2 +
 6 files changed, 115 insertions(+)
 create mode 100755 pkgs/servers/monitoring/zabbix/update.py

diff --git a/pkgs/servers/monitoring/zabbix/agent.nix b/pkgs/servers/monitoring/zabbix/agent.nix
index 4aaeb9f103d6..b2d775d69775 100644
--- a/pkgs/servers/monitoring/zabbix/agent.nix
+++ b/pkgs/servers/monitoring/zabbix/agent.nix
@@ -33,6 +33,8 @@ import ./versions.nix ({ version, sha256, ... }:
       cp conf/zabbix_agentd/*.conf $out/etc/zabbix_agentd.conf.d/
     '';
 
+    passthru.updateScript = ./update.py;
+
     meta = with lib; {
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index 0687e0eaf129..87488c03fe13 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -56,6 +56,8 @@ import ./versions.nix ({ version, sha256, vendorSha256 ? throw "unsupported vers
       ln -s $out/bin/zabbix_agent2 $out/sbin/zabbix_agentd
     '';
 
+    passthru.updateScript = ./update.py;
+
     meta = with lib; {
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
index 6ecc0b4f338f..5030a604276b 100644
--- a/pkgs/servers/monitoring/zabbix/proxy.nix
+++ b/pkgs/servers/monitoring/zabbix/proxy.nix
@@ -73,6 +73,8 @@ in
         cp -prvd database/postgresql/schema.sql $out/share/zabbix/database/postgresql/
       '';
 
+      passthru.updateScript = ./update.py;
+
       meta = with lib; {
         description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
         homepage = "https://www.zabbix.com/";
diff --git a/pkgs/servers/monitoring/zabbix/server.nix b/pkgs/servers/monitoring/zabbix/server.nix
index 3cffedd5aeb0..7a549824b0d1 100644
--- a/pkgs/servers/monitoring/zabbix/server.nix
+++ b/pkgs/servers/monitoring/zabbix/server.nix
@@ -87,6 +87,8 @@ in
         cp -prvd database/postgresql/*.sql $out/share/zabbix/database/postgresql/
       '';
 
+      passthru.updateScript = ./update.py;
+
       meta = with lib; {
         description = "An enterprise-class open source distributed monitoring solution";
         homepage = "https://www.zabbix.com/";
diff --git a/pkgs/servers/monitoring/zabbix/update.py b/pkgs/servers/monitoring/zabbix/update.py
new file mode 100755
index 000000000000..6de0f09912d9
--- /dev/null
+++ b/pkgs/servers/monitoring/zabbix/update.py
@@ -0,0 +1,105 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 git nix
+
+import json
+import os
+import re
+import shlex
+import subprocess
+import sys
+import tempfile
+from urllib.parse import urljoin
+from urllib.request import urlopen
+
+
+def run(*args, check=True, **kwargs):
+    print('$', *map(shlex.quote, args), file=sys.stderr)
+    p = subprocess.run(args, **kwargs)
+    if check:
+        p.check_returncode()
+    return p
+
+
+def respect_numbers(x):
+    parts = re.split(r'(\d+)', x)
+    for i, part in enumerate(parts):
+        try:
+            parts[i] = int(part, 10)
+        except ValueError:
+            pass
+    return tuple(parts)
+
+
+def get_lastest_link(url):
+    with urlopen(url) as r:
+        text = r.read()
+    i = text.find(b'<pre>') + 5
+    j = text.find(b'</pre>', i)
+    links = re.findall(r'(?<=href=")(?!\.\./").*?(?=")', text[i:j].decode('ascii'))
+    links.sort(key=respect_numbers)
+    return urljoin(url, links[-1])
+
+
+def replace(info, **kwargs):
+    attr, value = kwargs.popitem()
+    assert not kwargs
+    pos = info[attr]['pos']
+    with tempfile.NamedTemporaryFile(dir=os.path.dirname(pos['file']), mode='wb') as fout:
+        with open(pos['file'], 'rb') as fin:
+            for lineno, line in enumerate(fin, 1):
+                if lineno == pos['line']:
+                    indent = pos['column'] - 1
+                    line = ('%s%s = %s;\n' % (' ' * indent, attr, json.dumps(value))).encode('utf-8')
+                fout.write(line)
+        fout.flush()
+        os.rename(fout.name, pos['file'])
+        fout._closer.delete = False
+
+
+info = json.loads(run('nix-instantiate', '--expr', '--strict', '--json', '--eval', '''
+with builtins;
+mapAttrs (_: attrs:
+  mapAttrs (k: v:
+    {
+      value = v;
+      pos = unsafeGetAttrPos k attrs;
+    }
+  ) attrs
+) (
+  import ./versions.nix (x: x)
+)
+''', stdout=subprocess.PIPE, encoding='utf-8').stdout)
+
+for attr, info in info.items():
+    if attr == 'latest':
+        index_url = get_lastest_link('https://cdn.zabbix.com/zabbix/sources/stable/')
+    else:
+        m = re.match(r'[^.]*\.[^.]*', info['version']['value'])
+        index_url = urljoin('https://cdn.zabbix.com/zabbix/sources/stable/', m[0] + '/')
+    url = get_lastest_link(index_url)
+    m = re.search(r'(?<=-).*?(?=\.tar\.[^.]*$)', url)
+    version = m[0]
+    sha256 = run('nix-prefetch-url', '--type', 'sha256', url,
+                 stdout=subprocess.PIPE, encoding='utf-8').stdout.strip()
+
+    replace(info, version=version)
+    replace(info, sha256=sha256)
+    if 'vendorSha256' in info:
+        vendorSha256 = '0' * 52
+        replace(info, vendorSha256=vendorSha256)
+        args = ['nix-build', '--no-out-link',
+                '--argstr', 'attr', attr,
+                '-E', '{ attr }: with import ../../../.. {}; (zabbixFor attr).agent2.go-modules']
+        print('$', *map(shlex.quote, args), file=sys.stderr)
+        p = subprocess.Popen(args, stderr=subprocess.PIPE, encoding='utf-8')
+        for line in p.stderr:
+            sys.stderr.write(line)
+            m = re.match(r'^  got:    sha256:(.*)', line)
+            if m:
+                vendorSha256 = m[1]
+        p.wait()
+        replace(info, vendorSha256=vendorSha256)
+
+    run('git', 'commit',
+        '-m', 'zabbix: %s -> %s' % (info['version']['value'], version),
+        'versions.nix', check=False)
diff --git a/pkgs/servers/monitoring/zabbix/web.nix b/pkgs/servers/monitoring/zabbix/web.nix
index cbd095e234cc..c761c93208fb 100644
--- a/pkgs/servers/monitoring/zabbix/web.nix
+++ b/pkgs/servers/monitoring/zabbix/web.nix
@@ -22,6 +22,8 @@ import ./versions.nix ({ version, sha256, ... }:
       cp ${phpConfig} $out/share/zabbix/conf/zabbix.conf.php
     '';
 
+    passthru.updateScript = ./update.py;
+
     meta = with lib; {
       description = "An enterprise-class open source distributed monitoring solution (web frontend)";
       homepage = "https://www.zabbix.com/";
