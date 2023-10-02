From: "shadeyg56" <31134255+shadeyg56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Apply formatting from code review
Date: Mon, 02 Oct 2023 23:13:15 +0000
Message-ID: <258684.patch.d7e6e08eefc2@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/d7e6e08eefc2e176493d272a8a0fd52ac33a462b
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/tools/system/auto-cpufreq/default.nix | 38 +++++++++++++++++-----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 6bd475380857..9a74a58be205 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -1,4 +1,11 @@
-{ lib, python3Packages, fetchFromGitHub, substituteAll, wrapGAppsHook, gobject-introspection, gtk3 }:
+{ lib
+, python3Packages
+, fetchFromGitHub
+, substituteAll
+, wrapGAppsHook
+, gobject-introspection
+, gtk3
+}:
 
 python3Packages.buildPythonPackage rec {
   # use pyproject.toml instead of setup.py
@@ -14,11 +21,24 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-cALWWcmT1fVOof4Kgsbs+TMKB2dBpUF5VpFU3JM20Uc=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
-
-  buildInputs = [ gtk3 python3Packages.poetry-core ];
-
-  propagatedBuildInputs = with python3Packages; [ setuptools click distro psutil pygobject3 poetry-dynamic-versioning];
+  nativeBuildInputs = [ 
+    gobject-introspection
+    wrapGAppsHook
+  ];
+
+  buildInputs = [ 
+    gtk3 
+    python3Packages.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3Packages; [ 
+    click 
+    distro 
+    psutil 
+    pygobject3 
+    poetry-dynamic-versioning
+    setuptools 
+  ];
 
   doCheck = false;
   pythonImportsCheck = [ "auto_cpufreq" ];
@@ -41,8 +61,10 @@ python3Packages.buildPythonPackage rec {
     substituteInPlace auto_cpufreq/core.py --replace '/opt/auto-cpufreq/override.pickle' /var/run/override.pickle
     substituteInPlace scripts/org.auto-cpufreq.pkexec.policy --replace "/opt/auto-cpufreq/venv/bin/auto-cpufreq" $out/bin/auto-cpufreq
 
-    substituteInPlace auto_cpufreq/gui/app.py auto_cpufreq/gui/objects.py --replace "/usr/local/share/auto-cpufreq/images/icon.png" $out/share/pixmaps/auto-cpufreq.png
-    substituteInPlace auto_cpufreq/gui/app.py --replace "/usr/local/share/auto-cpufreq/scripts/style.css" $out/share/auto-cpufreq/scripts/style.css
+    substituteInPlace auto_cpufreq/gui/app.py auto_cpufreq/gui/objects.py \
+      --replace-fail "/usr/local/share/auto-cpufreq/images/icon.png" $out/share/pixmaps/auto-cpufreq.png
+    substituteInPlace auto_cpufreq/gui/app.py \
+      --replace-fail "/usr/local/share/auto-cpufreq/scripts/style.css" $out/share/auto-cpufreq/scripts/style.css
 
     '';
 
