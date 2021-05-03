From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulauncher: 5.9.0 -> 5.10.0 and patch
Date: Mon, 03 May 2021 03:48:40 +0000
Message-ID: <121557.patch.99c376e7d032@nixpkgs.nixlore.dev>
In-Reply-To: <121557@nixpkgs.nixlore.dev>
References: <121557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121557/commits/99c376e7d03246ae428ffb43030a2f472b55d966
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/ulauncher/add-nix-install-note.diff    | 17 +++++++++++++++++
 pkgs/applications/misc/ulauncher/default.nix    | 11 +++++++++--
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/ulauncher/add-nix-install-note.diff

diff --git a/pkgs/applications/misc/ulauncher/add-nix-install-note.diff b/pkgs/applications/misc/ulauncher/add-nix-install-note.diff
new file mode 100644
index 000000000000..07a3893a8e00
--- /dev/null
+++ b/pkgs/applications/misc/ulauncher/add-nix-install-note.diff
@@ -0,0 +1,17 @@
+diff --git a/ulauncher/config.py b/ulauncher/config.py
+index 0ae693b..fafc6b6 100644
+--- a/ulauncher/config.py
++++ b/ulauncher/config.py
+@@ -67,7 +67,11 @@ def get_data_path():
+     try:
+         return paths[0]
+     except:
+-        raise ProjectPathNotFoundError()
++        raise Exception("ProjectPathNotFoundError.\n\n\x1b[1m**Note added by Nixpkgs maintainer**\x1b[m\n" + \
++            "Ulauncher must be installed via nix-env, nix profile, or systemPackages.\n" + \
++            "Otherwise, Ulauncher tries to save /nix/store paths to settings.json,\n" + \
++            "which would break if those paths are later garbage-collected after\nupdating " + \
++            "Ulauncher.\n\nSee: https://github.com/NixOS/nixpkgs/pull/85350#issuecomment-614421246")
+ 
+ 
+ def is_wayland():
diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
index 989649ec4146..192ca0f7b433 100644
--- a/pkgs/applications/misc/ulauncher/default.nix
+++ b/pkgs/applications/misc/ulauncher/default.nix
@@ -20,13 +20,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ulauncher";
-  version = "5.9.0";
+  version = "5.10.0";
 
   disabled = python3Packages.isPy27;
 
   src = fetchurl {
     url = "https://github.com/Ulauncher/Ulauncher/releases/download/${version}/ulauncher_${version}.tar.gz";
-    sha256 = "sha256-jRCrkJcjUHDd3wF+Hkxg0QaW7YgIh7zM/KZ4TAH84/U=";
+    sha256 = "sha256-9CEfqOU7AT+Tyvhx+eiqUo6g3vnFZ6P3shOTZcTBNCo=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -62,6 +62,12 @@ python3Packages.buildPythonApplication rec {
     websocket_client
   ];
 
+  # Fixes error
+  #     Couldn’t recognize the image file format for file...
+  # at startup, see https://github.com/NixOS/nixpkgs/issues/56943
+  # and https://github.com/NixOS/nixpkgs/issues/89691#issuecomment-714398705.
+  strictDeps = false;
+
   checkInputs = with python3Packages; [
     mock
     pytest
@@ -72,6 +78,7 @@ python3Packages.buildPythonApplication rec {
   patches = [
     ./fix-path.patch
     ./0001-Adjust-get_data_path-for-NixOS.patch
+    ./add-nix-install-note.diff
     ./fix-extensions.patch
   ];
 
