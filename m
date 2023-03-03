From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] microsoft-edge: Replace comments by functions and add confirmation prompt
Date: Fri, 03 Mar 2023 19:51:23 +0000
Message-ID: <219395.patch.e3e9c2d58a78@nixpkgs.nixlore.dev>
In-Reply-To: <219395@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395/commits/e3e9c2d58a78ccfed4a4ec483b53637ee34ff972
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rik Huijzer <t.h.huijzer@rug.nl>
---
 .../browsers/microsoft-edge/update.py         | 98 +++++++++++--------
 1 file changed, 58 insertions(+), 40 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
index 2624be487963..ad725ef2ce16 100755
--- a/pkgs/applications/networking/browsers/microsoft-edge/update.py
+++ b/pkgs/applications/networking/browsers/microsoft-edge/update.py
@@ -8,45 +8,63 @@ import base64
 from debian.deb822 import Packages
 from debian.debian_support import Version
 
-# Download and extract the package list file
-packages_url = 'https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages.gz'
-handle = request.urlopen(packages_url)
-data = gzip.GzipFile(fileobj=handle).read()
-
-# Find latest version for each channel
-latest_packages: dict[str, Packages] = {}
-for package in Packages.iter_paragraphs(data, use_apt_pkg=False):
-  name: str = package['Package']
-  if not name.startswith('microsoft-edge-'):
-    continue
-  channel = name.replace('microsoft-edge-', '')
-  if channel not in latest_packages:
-    latest_packages[channel] = package
-  else:
-    old_package = latest_packages[channel]
-    if old_package.get_version() < package.get_version():  # type: ignore
+def packages():
+  packages_url = 'https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages.gz'
+  handle = request.urlopen(packages_url)
+  data = gzip.GzipFile(fileobj=handle).read()
+  return data
+
+def latest_packages(packages):
+  latest_packages: dict[str, Packages] = {}
+  for package in Packages.iter_paragraphs(packages, use_apt_pkg=False):
+    name: str = package['Package']
+    if not name.startswith('microsoft-edge-'):
+      continue
+    channel = name.replace('microsoft-edge-', '')
+    if channel not in latest_packages:
       latest_packages[channel] = package
+    else:
+      old_package = latest_packages[channel]
+      if old_package.get_version() < package.get_version():  # type: ignore
+        latest_packages[channel] = package
+  return latest_packages
+
+def nix_expressions(latest):
+  channel_strs: list[str] = []
+  for channel, package in latest.items():
+    print(f"Processing {channel} {package['Version']}")
+    match = Version.re_valid_version.match(package['Version'])
+    assert match is not None
+
+    version = match.group('upstream_version')
+    revision = match.group('debian_revision')
+    sri = 'sha256-' + base64.b64encode(bytes.fromhex(package['SHA256'])).decode('ascii')
+
+    channel_strs.append(f'''
+    {channel} = import ./browser.nix {{
+      channel = "{channel}";
+      version = "{version}";
+      revision = "{revision}";
+      sha256 = "{sri}";
+    }};''')
+  return channel_strs
+
+def write_expression():
+  latest = latest_packages(packages())
+  channel_strs = nix_expressions(latest)
+  nix_expr = f'''{{{''.join(channel_strs)}
+  }}'''
+
+  print(f'''
+This script will update the default.nix file with the following contents:
+{nix_expr}\n
+Are you sure you want to continue [y/N]?
+  ''')
+  response = input('> ')
+  if response.lower() != 'y':
+    print('Aborting')
+    exit(1)
+  with open('default.nix', 'w') as f:
+    f.write(nix_expr)
 
-# Generate a Nix expression for each channel
-channel_strs: list[str] = []
-for channel, package in latest_packages.items():
-  match = Version.re_valid_version.match(package['Version'])
-  assert match is not None
-
-  version = match.group('upstream_version')
-  revision = match.group('debian_revision')
-  sri = 'sha256-' + base64.b64encode(bytes.fromhex(package['SHA256'])).decode('ascii')
-
-  channel_strs.append(f'''
-  {channel} = import ./browser.nix {{
-    channel = "{channel}";
-    version = "{version}";
-    revision = "{revision}";
-    sha256 = "{sri}";
-  }};''')
-
-# Write the final expression
-nix_expr = f'''{{{'  '.join(channel_strs)}
-}}'''
-with open('default.nix', 'w') as f:
-  f.write(nix_expr)
+write_expression()
