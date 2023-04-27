From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bavarder: init at 0.1.0
Date: Thu, 27 Apr 2023 20:03:56 +0000
Message-ID: <228585.patch.7a25d1ef4adc@nixpkgs.nixlore.dev>
In-Reply-To: <228585@nixpkgs.nixlore.dev>
References: <228585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228585/commits/7a25d1ef4adc7a1061c2ee82709d29bb11aad875
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bavarder/default.nix   | 65 +++++++++++++++++++
 .../python-modules/baichat-py/default.nix     | 24 +++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 93 insertions(+)
 create mode 100644 pkgs/applications/misc/bavarder/default.nix
 create mode 100644 pkgs/development/python-modules/baichat-py/default.nix

diff --git a/pkgs/applications/misc/bavarder/default.nix b/pkgs/applications/misc/bavarder/default.nix
new file mode 100644
index 000000000000..d1796b989f46
--- /dev/null
+++ b/pkgs/applications/misc/bavarder/default.nix
@@ -0,0 +1,65 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, appstream-glib
+, blueprint-compiler
+, desktop-file-utils
+, glib
+, gettext
+, gobject-introspection
+, libadwaita
+, meson
+, ninja
+, pkg-config
+, python3Packages
+, wrapGAppsHook4
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bavarder";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Bavarder";
+    repo = "Bavarder";
+    rev = "0.1.0";
+    hash = "sha256-jeb9a99/wIzcKxklv/Z7DC6PlstrCPkTBFq1F5KiTMI=";
+  };
+
+  format = "other";
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    appstream-glib
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    glib
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    baichat-py
+    lxml
+    pygobject3
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Bavarder/Bavarder";
+    description = "Chit-chat with GPT ";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ _0xMRTT ];
+  };
+}
diff --git a/pkgs/development/python-modules/baichat-py/default.nix b/pkgs/development/python-modules/baichat-py/default.nix
new file mode 100644
index 000000000000..421aa4378d32
--- /dev/null
+++ b/pkgs/development/python-modules/baichat-py/default.nix
@@ -0,0 +1,24 @@
+{ stdenv
+, lib
+, buildPythonPackage
+, fetchPypi
+, aiohttp
+}:
+
+buildPythonPackage rec {
+  pname = "baichat-py";
+  version = "0.2.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "baichat_py";
+    hash = "sha256-g03jyNVEyXJPCJ17gFG6xXh9UZt2nOyskFQFnvVZsPs=";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+  ];
+
+  # No tests implemented.
+  doCheck = false;
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a8afdff022f..6531a4d1579e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38330,6 +38330,8 @@ with pkgs;
 
   avell-unofficial-control-center = python3Packages.callPackage ../applications/misc/avell-unofficial-control-center { };
 
+  bavarder = callPackage ../applications/misc/bavarder { };
+
   beep = callPackage ../misc/beep { };
 
   bees = callPackage ../tools/filesystems/bees { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0910ddca6a35..c0993b090388 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1175,6 +1175,8 @@ self: super: with self; {
 
   bagit = callPackage ../development/python-modules/bagit { };
 
+  baichat-py = callPackage ../development/python-modules/baichat-py { };
+
   banal = callPackage ../development/python-modules/banal { };
 
   bandit = callPackage ../development/python-modules/bandit { };
