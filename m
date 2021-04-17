From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] plover.plugins-manager: add patch back in
Date: Sat, 17 Apr 2021 12:17:08 +0000
Message-ID: <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/125ef20bb0b6e70b2ef9b3a5fb7d983de196902e
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without it:
Error while finding module specification for 'plover_plugins_manager.pip_wrapper'
  (ModuleNotFoundError: No module named 'plover_plugins_manager')
---
 pkgs/applications/misc/plover/default.nix     |  2 ++
 .../misc/plover/plugins_manager.patch         | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/misc/plover/plugins_manager.patch

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index eb5255549dad..9acb2123a485 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -71,6 +71,8 @@ rec {
       sha256 = "sha256-7OyGmSwOvoqwbBgXdfUUmwvjszUNRPlD4XyBeJ29vBg=";
     };
 
+    patches = [ ./plugins_manager.patch ];
+
     buildInputs = [
       # plover.dev
       dev
diff --git a/pkgs/applications/misc/plover/plugins_manager.patch b/pkgs/applications/misc/plover/plugins_manager.patch
new file mode 100644
index 000000000000..d5e68f2cbca6
--- /dev/null
+++ b/pkgs/applications/misc/plover/plugins_manager.patch
@@ -0,0 +1,22 @@
+diff --git a/plover_plugins_manager/__main__.py b/plover_plugins_manager/__main__.py
+index 9e03097..6204472 100644
+--- a/plover_plugins_manager/__main__.py
++++ b/plover_plugins_manager/__main__.py
+@@ -42,16 +42,7 @@ def pip(args, stdin=None, stdout=None, stderr=None, **kwargs):
+            'plover_plugins_manager.pip_wrapper',
+            '--disable-pip-version-check']
+     env = dict(os.environ)
+-    # Make sure user plugins are handled
+-    # even if user site is not enabled.
+-    if not running_under_virtualenv() and not site.ENABLE_USER_SITE:
+-        pypath = env.get('PYTHONPATH')
+-        if pypath is None:
+-            pypath = []
+-        else:
+-            pypath = pypath.split(os.pathsep)
+-        pypath.insert(0, site.USER_SITE)
+-        env['PYTHONPATH'] = os.pathsep.join(pypath)
++    env['PYTHONPATH'] = os.pathsep.join(sys.path + [site.USER_SITE])
+     command = args.pop(0)
+     if command == 'check':
+         cmd.append('check')
