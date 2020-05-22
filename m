From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xpra: fix #41106
Date: Fri, 22 May 2020 06:31:23 +0000
Message-ID: <88581.patch.79ac3258c9ab@nixpkgs.nixlore.dev>
In-Reply-To: <88581@nixpkgs.nixlore.dev>
References: <88581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88581/commits/79ac3258c9ab9defdb792a9e8bdb576f0d0c2ff8
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4459844e799b499893cf3af0e21f84c56c0357ed)
---
 pkgs/tools/X11/xpra/default.nix     |  1 +
 pkgs/tools/X11/xpra/fix-41106.patch | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/tools/X11/xpra/fix-41106.patch

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 1c095e944d41..507564d8fd64 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -27,6 +27,7 @@ in buildPythonApplication rec {
       inherit (xorg) xkeyboardconfig;
       inherit libfakeXinerama;
     })
+    ./fix-41106.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/X11/xpra/fix-41106.patch b/pkgs/tools/X11/xpra/fix-41106.patch
new file mode 100644
index 000000000000..06387c87154d
--- /dev/null
+++ b/pkgs/tools/X11/xpra/fix-41106.patch
@@ -0,0 +1,15 @@
+diff --git a/xpra/server/server_util.py b/xpra/server/server_util.py
+index 2ff2c0c..513201a 100644
+--- a/xpra/server/server_util.py
++++ b/xpra/server/server_util.py
+@@ -17,6 +17,10 @@ if PYTHON3:
+         return b"'" + s.replace(b"'", b"'\\''") + b"'"
+     
+     def xpra_runner_shell_script(xpra_file, starting_dir, socket_dir):
++        # Nixpkgs contortion:
++        # xpra_file points to a shell wrapper, not to the python script.
++        dirname, basename = os.path.split(xpra_file)
++        xpra_file = os.path.join(dirname, "."+basename+"-wrapped")
+         script = []
+         script.append(b"#!/bin/sh\n")
+         for var, value in os.environb.items():
