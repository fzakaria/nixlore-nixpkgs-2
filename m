From: "Luis" <admin@luiscaldas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added patch to support initial_preferences file
Date: Thu, 18 Aug 2022 15:21:06 +0000
Message-ID: <187300.patch.27df7602efc3@nixpkgs.nixlore.dev>
In-Reply-To: <187300@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300/commits/27df7602efc3e5d509ec5fe53865b2833a50e8f6
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix    |  2 ++
 .../chromium/patches/master-preferences.patch  | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/master-preferences.patch

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 1cfc90dd4f14..a2de03564472 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -160,6 +160,8 @@ let
       ./patches/no-build-timestamps.patch
       # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
       ./patches/widevine-79.patch
+      # Replace initial_preferences directory location (original path is besides binary)
+      ./patches/master-preferences.patch
     ];
 
     postPatch = ''
diff --git a/pkgs/applications/networking/browsers/chromium/patches/master-preferences.patch b/pkgs/applications/networking/browsers/chromium/patches/master-preferences.patch
new file mode 100644
index 000000000000..919be9b85e6e
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/master-preferences.patch
@@ -0,0 +1,18 @@
+--- a/chrome/browser/first_run/first_run_internal_linux.cc
++++ b/chrome/browser/first_run/first_run_internal_linux.cc
+@@ -20,14 +20,8 @@ bool IsOrganicFirstRun() {
+
+ base::FilePath InitialPrefsPath() {
+   // The standard location of the initial prefs is next to the chrome binary.
+-  base::FilePath initial_prefs;
+-  if (!base::PathService::Get(base::DIR_EXE, &initial_prefs))
+-    return base::FilePath();
+-
+-  base::FilePath new_path = initial_prefs.AppendASCII(installer::kInitialPrefs);
+-  if (base::PathIsReadable(new_path))
+-    return new_path;
+-
++  // ...but we patch it to use /etc/chromium
++  base::FilePath initial_prefs = base::FilePath("/etc/chromium");
+   return initial_prefs.AppendASCII(installer::kLegacyInitialPrefs);
+ }
