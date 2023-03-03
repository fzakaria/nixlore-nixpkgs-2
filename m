From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] microsoft-edge: Rewrite update script to use latest version
Date: Fri, 03 Mar 2023 19:51:22 +0000
Message-ID: <219395.patch.145150b7e5b3@nixpkgs.nixlore.dev>
In-Reply-To: <219395@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395/commits/145150b7e5b355b0e2b13f6765723aa6ac0ed5e2
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/microsoft-edge/update.py         | 52 +++++++++++++++++++
 .../browsers/microsoft-edge/update.sh         | 50 ------------------
 2 files changed, 52 insertions(+), 50 deletions(-)
 create mode 100755 pkgs/applications/networking/browsers/microsoft-edge/update.py
 delete mode 100755 pkgs/applications/networking/browsers/microsoft-edge/update.sh

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
new file mode 100755
index 000000000000..2624be487963
--- /dev/null
+++ b/pkgs/applications/networking/browsers/microsoft-edge/update.py
@@ -0,0 +1,52 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3Packages.packaging python3Packages.debian
+
+from urllib import request
+import gzip
+import base64
+
+from debian.deb822 import Packages
+from debian.debian_support import Version
+
+# Download and extract the package list file
+packages_url = 'https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages.gz'
+handle = request.urlopen(packages_url)
+data = gzip.GzipFile(fileobj=handle).read()
+
+# Find latest version for each channel
+latest_packages: dict[str, Packages] = {}
+for package in Packages.iter_paragraphs(data, use_apt_pkg=False):
+  name: str = package['Package']
+  if not name.startswith('microsoft-edge-'):
+    continue
+  channel = name.replace('microsoft-edge-', '')
+  if channel not in latest_packages:
+    latest_packages[channel] = package
+  else:
+    old_package = latest_packages[channel]
+    if old_package.get_version() < package.get_version():  # type: ignore
+      latest_packages[channel] = package
+
+# Generate a Nix expression for each channel
+channel_strs: list[str] = []
+for channel, package in latest_packages.items():
+  match = Version.re_valid_version.match(package['Version'])
+  assert match is not None
+
+  version = match.group('upstream_version')
+  revision = match.group('debian_revision')
+  sri = 'sha256-' + base64.b64encode(bytes.fromhex(package['SHA256'])).decode('ascii')
+
+  channel_strs.append(f'''
+  {channel} = import ./browser.nix {{
+    channel = "{channel}";
+    version = "{version}";
+    revision = "{revision}";
+    sha256 = "{sri}";
+  }};''')
+
+# Write the final expression
+nix_expr = f'''{{{'  '.join(channel_strs)}
+}}'''
+with open('default.nix', 'w') as f:
+  f.write(nix_expr)
diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.sh b/pkgs/applications/networking/browsers/microsoft-edge/update.sh
deleted file mode 100755
index c76c31c7f5a7..000000000000
--- a/pkgs/applications/networking/browsers/microsoft-edge/update.sh
+++ /dev/null
@@ -1,50 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl gzip
-
-# To update: ./update.sh > default.nix
-
-index_file=$(curl -sL https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages.gz | gzip -dc)
-
-echo "{"
-
-packages=()
-echo "$index_file" | while read -r line; do
-    if [[ "$line" =~ ^Package:[[:space:]]*(.*) ]]; then
-        Package="${BASH_REMATCH[1]}"
-    fi
-    if [[ "$line" =~ ^Version:[[:space:]]*(.*)-([a-zA-Z0-9+.~]*) ]]; then
-        Version="${BASH_REMATCH[1]}"
-        Revision="${BASH_REMATCH[2]}"
-    fi
-    if [[ "$line" =~ ^SHA256:[[:space:]]*(.*) ]]; then
-        SHA256="${BASH_REMATCH[1]}"
-    fi
-
-    if ! [[ "$line" ]]; then
-        found=0
-        for i in "${packages[@]}"; do
-            if [[ "$i" == "$Package" ]]; then
-                found=1
-            fi
-        done
-
-        if (( ! $found )); then
-            channel="${Package##*-}"
-            name="${Package%-${channel}}"
-            cat <<EOF
-  ${channel} = import ./browser.nix {
-    channel = "${channel}";
-    version = "${Version}";
-    revision = "${Revision}";
-    sha256 = "sha256:$(nix-hash --type sha256 --to-base32 ${SHA256})";
-  };
-EOF
-        fi
-
-        packages+=($Package)
-        Package=""
-        Version=""
-    fi
-done
-
-echo "}"
