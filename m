From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra: fix SyntaxError: invalid syntax
Date: Tue, 03 May 2022 17:50:47 +0000
Message-ID: <171424.patch.b251d26f8d7b@nixpkgs.nixlore.dev>
In-Reply-To: <171424@nixpkgs.nixlore.dev>
References: <171424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171424/commits/b251d26f8d7bf81cf8cb46c7931c5d2990a5e4ab
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xpra/default.nix      |  1 +
 pkgs/tools/X11/xpra/fix-122159.patch | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/tools/X11/xpra/fix-122159.patch

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 656b9ee60067..5da2ba13e644 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -56,6 +56,7 @@ in buildPythonApplication rec {
       inherit libfakeXinerama;
     })
     ./fix-41106.patch  # https://github.com/NixOS/nixpkgs/issues/41106
+    ./fix-122159.patch  # https://github.com/NixOS/nixpkgs/issues/122159
   ];
 
   INCLUDE_DIRS = "${pam}/include";
diff --git a/pkgs/tools/X11/xpra/fix-122159.patch b/pkgs/tools/X11/xpra/fix-122159.patch
new file mode 100644
index 000000000000..b3ca0e850f4b
--- /dev/null
+++ b/pkgs/tools/X11/xpra/fix-122159.patch
@@ -0,0 +1,15 @@
+--- a/xpra/scripts/main.py
++++ b/xpra/scripts/main.py
+@@ -90,6 +90,12 @@
+ 
+ 
+ def main(script_file, cmdline):
++    # Nixpkgs contortion:
++    # script_file points to a shell wrapper, not to the python script.
++    dirname, basename = os.path.split(script_file)
++    script_file = os.path.join(dirname, "."+basename+"-wrapped")
++    cmdline[0] = script_file
++
+     ml = envint("XPRA_MEM_USAGE_LOGGER")
+     if ml>0:
+         from xpra.util import start_mem_watcher
