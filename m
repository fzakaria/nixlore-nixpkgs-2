From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-open-with-portal: init
Date: Thu, 18 Aug 2022 14:38:51 +0000
Message-ID: <187293.patch.41ef90f014dc@nixpkgs.nixlore.dev>
In-Reply-To: <187293@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293/commits/41ef90f014dc2c8f08fb91339278306d637357f3
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../X11/xdg-open-with-portal/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/X11/xdg-open-with-portal/default.nix

diff --git a/pkgs/tools/X11/xdg-open-with-portal/default.nix b/pkgs/tools/X11/xdg-open-with-portal/default.nix
new file mode 100644
index 000000000000..df3517299378
--- /dev/null
+++ b/pkgs/tools/X11/xdg-open-with-portal/default.nix
@@ -0,0 +1,37 @@
+{ writeShellScriptBin
+, glib
+}:
+writeShellScriptBin "xdg-open" ''
+  # uncomment to get logs somewhere and tail -f it.
+  # exec > >(tee -i ~/dev/xdg-open-portal-log.txt)
+  # exec 2>&1
+
+  set -xeuo pipefail
+
+  targetFile=$1
+
+  # Some programs run xdg-open with no stderr available so || true is needed
+  >&2 echo "xdg-open workaround: using org.freedesktop.portal to open $targetFile" || true
+
+  if [ -e "$targetFile" ]; then
+    exec {targetFileReadFd}< "$targetFile"
+    ${glib}/bin/gdbus call --session \
+      --dest org.freedesktop.portal.Desktop \
+      --object-path /org/freedesktop/portal/desktop \
+      --method org.freedesktop.portal.OpenURI.OpenFile \
+      --timeout 5 \
+      "" "$targetFileReadFd" {}
+      exec {targetFileReadFd}>&- || true
+  else
+    if ! echo "$targetFile" | grep -q '://'; then
+      targetFile="https://$targetFile"
+    fi
+
+    ${glib}/bin/gdbus call --session \
+      --dest org.freedesktop.portal.Desktop \
+      --object-path /org/freedesktop/portal/desktop \
+      --method org.freedesktop.portal.OpenURI.OpenURI \
+      --timeout 5 \
+      "" "$targetFile" {}
+  fi
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f50864cf6b41..46f802fab253 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31713,6 +31713,8 @@ with pkgs;
     w3m = buildPackages.w3m-batch;
   };
 
+  xdg-open-with-portal = callPackage ../tools/X11/xdg-open-with-portal { };
+
   xdgmenumaker = callPackage ../applications/misc/xdgmenumaker { };
 
   xdotool = callPackage ../tools/X11/xdotool { };
