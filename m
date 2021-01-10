From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jellyfin-mpv-shim: 1.7.1 -> 1.8.1
Date: Sun, 10 Jan 2021 23:39:46 +0000
Message-ID: <108989.patch.2480ae09713f@nixpkgs.nixlore.dev>
In-Reply-To: <108989@nixpkgs.nixlore.dev>
References: <108989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108989/commits/2480ae09713fbf5a807c5893797b6478238f6849
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/jellyfin-mpv-shim/default.nix       | 31 ++++++-------------
 .../disable-desktop-client.patch              | 12 -------
 .../disable-update-check.patch                | 15 ---------
 .../patches/disable-desktop-client.patch      | 16 ++++++++++
 .../patches/disable-update-check.patch        | 19 ++++++++++++
 .../video/jellyfin-mpv-shim/patches/series    |  2 ++
 6 files changed, 46 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/video/jellyfin-mpv-shim/disable-desktop-client.patch
 delete mode 100644 pkgs/applications/video/jellyfin-mpv-shim/disable-update-check.patch
 create mode 100644 pkgs/applications/video/jellyfin-mpv-shim/patches/disable-desktop-client.patch
 create mode 100644 pkgs/applications/video/jellyfin-mpv-shim/patches/disable-update-check.patch
 create mode 100644 pkgs/applications/video/jellyfin-mpv-shim/patches/series

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 475b04c58620..f3ba7ba18a63 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -1,38 +1,24 @@
-{ stdenv, buildPythonApplication, fetchFromGitHub, callPackage
+{ stdenv, buildPythonApplication, fetchPypi, callPackage
 , mpv, python-mpv-jsonipc, jellyfin-apiclient-python
-, pillow, tkinter, pystray, jinja2, pywebview }:
+, pillow, tkinter, pystray, jinja2, pywebview, pydantic }:
 
 let
   shaderPack = callPackage ./shader-pack.nix {};
 in
 buildPythonApplication rec {
   pname = "jellyfin-mpv-shim";
-  version = "1.7.1";
+  version = "1.8.1";
 
-  src = fetchFromGitHub {
-    owner = "iwalton3";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0alrh5h3f8pq9mrq09jmpqa0yslxsjqwij6kwn24ggbwc10zkq75";
-    fetchSubmodules = true; # needed for display_mirror css file
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5fb50be6e51e81db4773c3c6b9c2dcf0e4295a7c347f157cf33e24e45826204d";
   };
 
   patches = [
-    ./disable-desktop-client.patch
-    ./disable-update-check.patch
+    patches/disable-desktop-client.patch
+    patches/disable-update-check.patch
   ];
 
-  # override $HOME directory:
-  #   error: [Errno 13] Permission denied: '/homeless-shelter'
-  #
-  # remove jellyfin_mpv_shim/win_utils.py:
-  #   ModuleNotFoundError: No module named 'win32gui'
-  preCheck = ''
-    export HOME=$TMPDIR
-
-    rm jellyfin_mpv_shim/win_utils.py
-  '';
-
   postPatch = ''
     # link the default shader pack
     ln -s ${shaderPack} jellyfin_mpv_shim/default_shader_pack
@@ -43,6 +29,7 @@ buildPythonApplication rec {
     mpv
     pillow
     python-mpv-jsonipc
+    pydantic
 
     # gui dependencies
     pystray
diff --git a/pkgs/applications/video/jellyfin-mpv-shim/disable-desktop-client.patch b/pkgs/applications/video/jellyfin-mpv-shim/disable-desktop-client.patch
deleted file mode 100644
index 996225efb3a5..000000000000
--- a/pkgs/applications/video/jellyfin-mpv-shim/disable-desktop-client.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/setup.py b/setup.py
-index a831959..2206e6e 100644
---- a/setup.py
-+++ b/setup.py
-@@ -25,7 +25,6 @@ setup(
-     entry_points={
-         'console_scripts': [
-             'jellyfin-mpv-shim=jellyfin_mpv_shim.mpv_shim:main',
--            'jellyfin-mpv-desktop=jellyfin_mpv_shim.mpv_shim:main_desktop',
-         ]
-     },
-     classifiers=[
diff --git a/pkgs/applications/video/jellyfin-mpv-shim/disable-update-check.patch b/pkgs/applications/video/jellyfin-mpv-shim/disable-update-check.patch
deleted file mode 100644
index 6941b956e854..000000000000
--- a/pkgs/applications/video/jellyfin-mpv-shim/disable-update-check.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/jellyfin_mpv_shim/conf.py b/jellyfin_mpv_shim/conf.py
-index 0ab9326..ccedc17 100644
---- a/jellyfin_mpv_shim/conf.py
-+++ b/jellyfin_mpv_shim/conf.py
-@@ -88,8 +88,8 @@ class Settings(object):
-         "sync_revert_seek":     True,
-         "sync_osd_message":     True,
-         "screenshot_menu":      True,
--        "check_updates":        True,
--        "notify_updates":       True,
-+        "check_updates":        False,
-+        "notify_updates":       False,
-         "lang":                 None,
-         "desktop_scale":        1.0,
-     }
diff --git a/pkgs/applications/video/jellyfin-mpv-shim/patches/disable-desktop-client.patch b/pkgs/applications/video/jellyfin-mpv-shim/patches/disable-desktop-client.patch
new file mode 100644
index 000000000000..5248eac83c10
--- /dev/null
+++ b/pkgs/applications/video/jellyfin-mpv-shim/patches/disable-desktop-client.patch
@@ -0,0 +1,16 @@
+---
+ setup.py |    1 -
+ 1 file changed, 1 deletion(-)
+
+Index: b/setup.py
+===================================================================
+--- a/setup.py
++++ b/setup.py
+@@ -25,7 +25,6 @@ setup(
+     entry_points={
+         "console_scripts": [
+             "jellyfin-mpv-shim=jellyfin_mpv_shim.mpv_shim:main",
+-            "jellyfin-mpv-desktop=jellyfin_mpv_shim.mpv_shim:main_desktop",
+         ]
+     },
+     classifiers=[
diff --git a/pkgs/applications/video/jellyfin-mpv-shim/patches/disable-update-check.patch b/pkgs/applications/video/jellyfin-mpv-shim/patches/disable-update-check.patch
new file mode 100644
index 000000000000..791a7f21bb09
--- /dev/null
+++ b/pkgs/applications/video/jellyfin-mpv-shim/patches/disable-update-check.patch
@@ -0,0 +1,19 @@
+---
+ jellyfin_mpv_shim/conf.py |    4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+Index: b/jellyfin_mpv_shim/conf.py
+===================================================================
+--- a/jellyfin_mpv_shim/conf.py
++++ b/jellyfin_mpv_shim/conf.py
+@@ -105,8 +105,8 @@ class Settings(BaseModel):
+     sync_revert_seek: bool = True
+     sync_osd_message: bool = True
+     screenshot_menu: bool = True
+-    check_updates: bool = True
+-    notify_updates: bool = True
++    check_updates: bool = False
++    notify_updates: bool = False
+     lang: Optional[str] = None
+     desktop_scale: float = 1.0
+     discord_presence: bool = False
diff --git a/pkgs/applications/video/jellyfin-mpv-shim/patches/series b/pkgs/applications/video/jellyfin-mpv-shim/patches/series
new file mode 100644
index 000000000000..6ee7b6899dbc
--- /dev/null
+++ b/pkgs/applications/video/jellyfin-mpv-shim/patches/series
@@ -0,0 +1,2 @@
+disable-update-check.patch
+disable-desktop-client.patch
