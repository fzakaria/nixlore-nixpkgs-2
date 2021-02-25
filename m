From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-boot: read kernel-version from toplevel
Date: Thu, 25 Feb 2021 12:06:16 +0000
Message-ID: <114351.patch.95f708795a11@nixpkgs.nixlore.dev>
In-Reply-To: <114351@nixpkgs.nixlore.dev>
References: <114351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114351/commits/95f708795a1144c980bcf92eba17f16dddddbdf4
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Falls back to the old behaviour of guessing the version form the modules
directory. Also handle the case where said directory is absent.
---
 .../loader/systemd-boot/systemd-boot-builder.py     | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6bee900c6830..51c7e7d551a8 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -74,9 +74,16 @@ def describe_generation(generation_dir):
     except IOError:
         nixos_version = "Unknown"
 
-    kernel_dir = os.path.dirname(os.path.realpath("%s/kernel" % generation_dir))
-    module_dir = glob.glob("%s/lib/modules/*" % kernel_dir)[0]
-    kernel_version = os.path.basename(module_dir)
+    try:
+        with open("%s/kernel-version" % generation_dir) as f:
+            kernel_version = f.read()
+    except IOError:
+        kernel_dir = os.path.dirname(os.path.realpath("%s/kernel" % generation_dir))
+        try:
+            module_dir = glob.glob("%s/lib/modules/*" % kernel_dir)[0]
+            kernel_version = os.path.basename(module_dir)
+        except IndexError:
+            kernel_version = "Unknown"
 
     build_time = int(os.path.getctime(generation_dir))
     build_date = datetime.datetime.fromtimestamp(build_time).strftime('%F')
