From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] auto-cpufreq: 2.0.0 -> 2.1.0
Date: Mon, 02 Oct 2023 23:13:14 +0000
Message-ID: <258684.patch.b2077fb81222@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/b2077fb81222e069b9fe0535fef9339d667f02ed
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix    | 11 ++++--
 .../auto-cpufreq/fix-version-output.patch     | 20 +++++-----
 .../prevent-install-and-copy.patch            | 13 ++++---
 .../system/auto-cpufreq/prevent-update.patch  | 38 +++++++------------
 4 files changed, 38 insertions(+), 44 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index c0c6994f2da8..6bd475380857 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -1,21 +1,24 @@
 { lib, python3Packages, fetchFromGitHub, substituteAll, wrapGAppsHook, gobject-introspection, gtk3 }:
 
 python3Packages.buildPythonPackage rec {
+  # use pyproject.toml instead of setup.py
+  format = "pyproject";
+
   pname = "auto-cpufreq";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-164Gi1Oo9Tfd58aDq/3UjsWeS4rAZ39xCEhBgqv+GtI=";
+    hash = "sha256-cALWWcmT1fVOof4Kgsbs+TMKB2dBpUF5VpFU3JM20Uc=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
 
-  buildInputs = with pkgs; [ gtk3 ];
+  buildInputs = [ gtk3 python3Packages.poetry-core ];
 
-  propagatedBuildInputs = with python3Packages; [ setuptools-git-versioning click distro psutil pygobject3 ];
+  propagatedBuildInputs = with python3Packages; [ setuptools click distro psutil pygobject3 poetry-dynamic-versioning];
 
   doCheck = false;
   pythonImportsCheck = [ "auto_cpufreq" ];
diff --git a/pkgs/tools/system/auto-cpufreq/fix-version-output.patch b/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
index fad9f091da40..7e604a37ed95 100644
--- a/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
+++ b/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
@@ -1,19 +1,17 @@
 diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
-index 99397a9..f3ef28f 100755
+index 0ef4315..66fd9e2 100755
 --- a/auto_cpufreq/core.py
 +++ b/auto_cpufreq/core.py
-@@ -144,26 +144,10 @@ except PermissionError:
+@@ -145,26 +145,8 @@ except PermissionError:
  
  # display running version of auto-cpufreq
  def app_version():
-+    print("auto-cpufreq version: @version@")
-+    print("Git commit: v@version@")
- 
+-
 -    print("auto-cpufreq version: ", end="")
- 
+-
 -    # snap package
 -    if os.getenv("PKG_MARKER") == "SNAP":
--        print(getoutput("echo \(Snap\) $SNAP_VERSION"))
+-        print(getoutput(r"echo \(Snap\) $SNAP_VERSION"))
 -    # aur package
 -    elif dist_name in ["arch", "manjaro", "garuda"]:
 -        aur_pkg_check = call("pacman -Qs auto-cpufreq > /dev/null", shell=True)
@@ -28,6 +26,8 @@ index 99397a9..f3ef28f 100755
 -        except Exception as e:
 -            print(repr(e))
 -            pass
- def verify_update():
-     # Specify the repository and package name
-     # IT IS IMPORTANT TO  THAT IF THE REPOSITORY STRUCTURE IS CHANGED, THE FOLLOWING FUNCTION NEEDS TO BE UPDATED ACCORDINGLY
\ No newline at end of file
++   print("auto-cpufreq version: @version@")
++   print("Git commit: v@version@")
+ 
+ def check_for_update():
+     # returns True if a new release is available from the GitHub repo
diff --git a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
index 9b5bffb5591e..eb3e8e21b295 100644
--- a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
+++ b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
@@ -113,11 +113,11 @@ index 99397a9..48a377a 100755
  
  def gov_check():
 
-diff --git a/bin/auto-cpufreq b/bin/auto-cpufreq
-index b89d925..b73974c 100755
---- a/bin/auto-cpufreq
-+++ b/bin/auto-cpufreq
-@@ -189,41 +189,9 @@
+diff --git a/auto_cpufreq/bin/auto_cpufreq.py b/auto_cpufreq/bin/auto_cpufreq.py
+index db2b84d..9c3caf3 100755
+--- a/auto_cpufreq/bin/auto_cpufreq.py
++++ b/auto_cpufreq/bin/auto_cpufreq.py
+@@ -189,41 +189,9 @@ def main(config, daemon, debug, update, install, remove, live, log, monitor, sta
              print("https://github.com/AdnanHodzic/auto-cpufreq/#donate")
              footer()
          elif install:
@@ -160,4 +160,5 @@ index b89d925..b73974c 100755
 +            print("remove is disabled in the nix package")
          elif update:
              root_check()
-             if os.getenv("PKG_MARKER") == "SNAP":
\ No newline at end of file
+             custom_dir = "/opt/auto-cpufreq/source"
+
diff --git a/pkgs/tools/system/auto-cpufreq/prevent-update.patch b/pkgs/tools/system/auto-cpufreq/prevent-update.patch
index 77169cc3fbe7..58aa742c5c20 100644
--- a/pkgs/tools/system/auto-cpufreq/prevent-update.patch
+++ b/pkgs/tools/system/auto-cpufreq/prevent-update.patch
@@ -1,21 +1,8 @@
-diff --git a/requirements.txt b/requirements.txt
-index f492cac..1cbad0d 100755
---- a/requirements.txt
-+++ b/requirements.txt
-@@ -2,5 +2,4 @@ setuptools
- psutil
- click
- distro
--requests
--PyGObject
-\ No newline at end of file
-+PyGObject
-
 diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
-index 99397a9..697fb68 100755
+index 0ef4315..fe9dc25 100755
 --- a/auto_cpufreq/core.py
 +++ b/auto_cpufreq/core.py
-@@ -18,7 +18,6 @@ from math import isclose
+@@ -19,7 +19,6 @@ from math import isclose
  from pathlib import Path
  from shutil import which
  from subprocess import getoutput, call, run, check_output, DEVNULL
@@ -24,11 +11,12 @@ index 99397a9..697fb68 100755
  
  # execution timestamp used in countdown func
 
-diff --git a/bin/auto-cpufreq b/bin/auto-cpufreq
-index 4e94e55..ee164b2 100755
---- a/bin/auto-cpufreq
-+++ b/bin/auto-cpufreq
-@@ -225,45 +225,7 @@ def main(config, daemon, debug, update, install, remove, live, log, monitor, sta
+
+diff --git a/auto_cpufreq/bin/auto_cpufreq.py b/auto_cpufreq/bin/auto_cpufreq.py
+index db2b84d..0425338 100755
+--- a/auto_cpufreq/bin/auto_cpufreq.py
++++ b/auto_cpufreq/bin/auto_cpufreq.py
+@@ -225,47 +225,7 @@ def main(config, daemon, debug, update, install, remove, live, log, monitor, sta
                  remove_daemon()
                  remove_complete_msg()
          elif update:
@@ -55,7 +43,9 @@ index 4e94e55..ee164b2 100755
 -            elif subprocess.run(["bash", "-c", "command -v pacman >/dev/null 2>&1"]).returncode == 0 and subprocess.run(["bash", "-c", "pacman -Q auto-cpufreq >/dev/null 2>&1"]).returncode == 0:
 -                print("Arch-based distribution with AUR support detected. Please refresh auto-cpufreq using your AUR helper.")
 -            else:
--                verify_update()
+-                is_new_update = check_for_update()
+-                if not is_new_update:
+-                    return
 -                ans = input("Do you want to update auto-cpufreq to the latest release? [Y/n]: ").strip().lower()
 -                if not os.path.exists(custom_dir):
 -                    os.makedirs(custom_dir)
@@ -71,7 +61,7 @@ index 4e94e55..ee164b2 100755
 -                    run(["auto-cpufreq", "--version"])
 -                else:
 -                    print("Aborted")
-+            print("Update is disabled in the Nix package")
++             print("Update is disabled in the Nix package")
  
- if __name__ == "__main__":
-     main()
+         elif completions:
+             if completions == "bash":
