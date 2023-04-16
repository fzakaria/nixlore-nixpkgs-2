From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: 1.7.1 -> 1.9.7
Date: Sun, 16 Apr 2023 12:22:48 +0000
Message-ID: <226458.patch.01de1c456994@nixpkgs.nixlore.dev>
In-Reply-To: <226458@nixpkgs.nixlore.dev>
References: <226458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226458/commits/01de1c4569947df5f3bd36b2e8042023666bde66
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix    |  46 +++--
 .../auto-cpufreq/fix-version-output.patch     |  37 ----
 .../prevent-install-and-copy.patch            | 168 ------------------
 3 files changed, 29 insertions(+), 222 deletions(-)
 delete mode 100644 pkgs/tools/system/auto-cpufreq/fix-version-output.patch
 delete mode 100644 pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index b72ee7a6911f..155dc63b6b39 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -1,40 +1,52 @@
-{ lib, python3Packages, fetchFromGitHub, substituteAll }:
+{ lib, python3Packages, fetchFromGitHub }:
 
 python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
-  version = "1.7.1";
+  version = "1.9.7";
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1r27ydv258c6pc82za0wq8q8fj0j3r50c8wxc6r7dwr6wx8q3asx";
+    sha256 = "sha256-SOkPQmKf4OLZnfwR36PG9t74gIip+QvTzb5LQC5b9ZY=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ click distro psutil ];
+  propagatedBuildInputs = with python3Packages; [
+    click
+    distro
+    psutil
+    setuptools
+  ];
 
   doCheck = false;
   pythonImportsCheck = [ "auto_cpufreq" ];
 
-  patches = [
-    # hardcodes version output
-    (substituteAll {
-      src = ./fix-version-output.patch;
-      inherit version;
-    })
-
-    # patch to prevent script copying and to disable install
-    ./prevent-install-and-copy.patch
-  ];
+  postPatch = ''
+    sed -i setup.py \
+      -e 's|"setuptools-git-versioning"||'
+
+    sed -i auto_cpufreq/core.py \
+      -e 's|/usr/local/share/auto-cpufreq/scripts/|/run/current-system/sw/bin/|' \
+      -e 's|def cpufreqctl():|def cpufreqctl():\n    pass\n    return|' \
+      -e 's|def cpufreqctl_restore():|def cpufreqctl_restore():\n    pass\n    return|' \
+      -e 's|def deploy_daemon():|def deploy_daemon():\n    pass\n    return|' \
+      -e 's|def deploy_daemon_performance():|def deploy_daemon_performance():\n    pass\n    return|' \
+      -e 's|def remove():|def remove():\n    pass\n    return|' \
+      -e 's|def app_version():|def app_version():\n    print("auto-cpufreq version: @version@")\n    print("Git commit: v@version@")\n    pass\n    return|'
+
+    sed -i scripts/auto-cpufreq.service \
+      -e '/^WorkingDirectory=/d' \
+      -e '/^Environment=/d' \
+      -e 's|ExecStart=.*/bin|ExecStart='$out'/bin|'
+  '';
 
   postInstall = ''
     # copy script manually
-    cp ${src}/scripts/cpufreqctl.sh $out/bin/cpufreqctl.auto-cpufreq
+    cp scripts/cpufreqctl.sh $out/bin/cpufreqctl.auto-cpufreq
 
     # systemd service
     mkdir -p $out/lib/systemd/system
-    cp ${src}/scripts/auto-cpufreq.service $out/lib/systemd/system
-    substituteInPlace $out/lib/systemd/system/auto-cpufreq.service --replace "/usr/local" $out
+    cp scripts/auto-cpufreq.service $out/lib/systemd/system/auto-cpufreq.service
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/system/auto-cpufreq/fix-version-output.patch b/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
deleted file mode 100644
index 69293a4c3dc2..000000000000
--- a/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
+++ /dev/null
@@ -1,37 +0,0 @@
---- a/auto_cpufreq/core.py
-+++ b/auto_cpufreq/core.py
-@@ -68,32 +68,8 @@ dist_name = distro.id()
- 
- # display running version of auto-cpufreq
- def app_version():
--
--    print("auto-cpufreq version:")
--
--    # snap package
--    if os.getenv("PKG_MARKER") == "SNAP":
--        print(getoutput("echo Snap: $SNAP_VERSION"))
--    # aur package
--    elif dist_name in ["arch", "manjaro", "garuda"]:
--        aur_pkg_check = call("pacman -Qs auto-cpufreq > /dev/null", shell=True)
--        if aur_pkg_check == 1:
--            print(
--                "Git commit:",
--                check_output(["git", "describe", "--always"]).strip().decode(),
--            )
--        else:
--            print(getoutput("pacman -Qi auto-cpufreq | grep Version"))
--    else:
--        # source code (auto-cpufreq-installer)
--        try:
--            print(
--                "Git commit:",
--                check_output(["git", "describe", "--always"]).strip().decode(),
--            )
--        except Exception as e:
--            print(repr(e))
--            pass
-+    print("auto-cpufreq version: @version@")
-+    print("Git commit: v@version@")
- 
- 
- def app_res_use():
diff --git a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
deleted file mode 100644
index 41bd3dc5916e..000000000000
--- a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
+++ /dev/null
@@ -1,168 +0,0 @@
-diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
-index 83d0d64..04b5035 100644
---- a/auto_cpufreq/core.py
-+++ b/auto_cpufreq/core.py
-@@ -204,35 +204,13 @@ def get_current_gov():
- 
- 
- def cpufreqctl():
--    """
--    deploy cpufreqctl script
--    """
--
--    # detect if running on a SNAP
--    if os.getenv("PKG_MARKER") == "SNAP":
--        pass
--    else:
--        # deploy cpufreqctl.auto-cpufreq script
--        if os.path.isfile("/usr/bin/cpufreqctl"):
--            shutil.copy(
--                SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq"
--            )
--        else:
--            shutil.copy(
--                SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq"
--            )
-+    # scripts are already in the correct place
-+    pass
- 
- 
- def cpufreqctl_restore():
--    """
--    remove cpufreqctl.auto-cpufreq script
--    """
--    # detect if running on a SNAP
--    if os.getenv("PKG_MARKER") == "SNAP":
--        pass
--    else:
--        if os.path.isfile("/usr/bin/cpufreqctl.auto-cpufreq"):
--            os.remove("/usr/bin/cpufreqctl.auto-cpufreq")
-+    # no need to restore
-+    pass
- 
- 
- def footer(l=79):
-@@ -276,76 +254,13 @@ def remove_complete_msg():
- 
- 
- def deploy_daemon():
--    print("\n" + "-" * 21 + " Deploying auto-cpufreq as a daemon " + "-" * 22 + "\n")
--
--    # deploy cpufreqctl script func call
--    cpufreqctl()
--
--    print("* Turn off bluetooth on boot")
--    btconf = Path("/etc/bluetooth/main.conf")
--    try:
--        orig_set = "AutoEnable=true"
--        change_set = "AutoEnable=false"
--        with btconf.open(mode="r+") as f:
--            content = f.read()
--            f.seek(0)
--            f.truncate()
--            f.write(content.replace(orig_set, change_set))
--    except Exception as e:
--        print(f"\nERROR:\nWas unable to turn off bluetooth on boot\n{repr(e)}")
--
--    auto_cpufreq_stats_path.touch(exist_ok=True)
--
--    print("\n* Deploy auto-cpufreq install script")
--    shutil.copy(
--        SCRIPTS_DIR / "auto-cpufreq-install.sh", "/usr/bin/auto-cpufreq-install"
--    )
--
--    print("\n* Deploy auto-cpufreq remove script")
--    shutil.copy(SCRIPTS_DIR / "auto-cpufreq-remove.sh", "/usr/bin/auto-cpufreq-remove")
--
--    call("/usr/bin/auto-cpufreq-install", shell=True)
-+    # prevent needless copying and system changes
-+    pass
- 
- 
- # remove auto-cpufreq daemon
- def remove():
--
--    # check if auto-cpufreq is installed
--    if not os.path.exists("/usr/bin/auto-cpufreq-remove"):
--        print("\nauto-cpufreq daemon is not installed.\n")
--        sys.exit(1)
--
--    print("\n" + "-" * 21 + " Removing auto-cpufreq daemon " + "-" * 22 + "\n")
--
--    print("* Turn on bluetooth on boot")
--    btconf = "/etc/bluetooth/main.conf"
--    try:
--        orig_set = "AutoEnable=true"
--        change_set = "AutoEnable=false"
--        with open(btconf, "r+") as f:
--            content = f.read()
--            f.seek(0)
--            f.truncate()
--            f.write(content.replace(change_set, orig_set))
--    except Exception as e:
--        print(f"\nERROR:\nWas unable to turn on bluetooth on boot\n{repr(e)}")
--
--    # run auto-cpufreq daemon install script
--    call("/usr/bin/auto-cpufreq-remove", shell=True)
--
--    # remove auto-cpufreq-remove
--    os.remove("/usr/bin/auto-cpufreq-remove")
--
--    # delete stats file
--    if auto_cpufreq_stats_path.exists():
--        if auto_cpufreq_stats_file is not None:
--            auto_cpufreq_stats_file.close()
--
--        auto_cpufreq_stats_path.unlink()
--
--    # restore original cpufrectl script
--    cpufreqctl_restore()
--
-+    pass
- 
- def gov_check():
-     for gov in get_avail_gov():
-diff --git a/scripts/cpufreqctl.sh b/scripts/cpufreqctl.sh
-index 63a2b5b..e157efe 100755
---- a/scripts/cpufreqctl.sh
-+++ b/scripts/cpufreqctl.sh
-@@ -467,35 +467,21 @@ fi
- 
- if [ $OPTION = "--install" ]
- then
--  echo 'installing helpers...'
--  cp $0 /usr/bin/
--  echo 'installing policy...'
--  cp $(dirname "$(readlink -f "$0")")/konkor.cpufreq.policy /usr/share/polkit-1/actions/
--  echo 'installing fonts...'
--  mkdir -p /usr/share/fonts/truetype/cpufreq
--  cp $(dirname "$(readlink -f "$0")")/fonts/cpufreq.ttf /usr/share/fonts/truetype/cpufreq/
--  echo "done"
-+  echo "install is disabled in the nix package"
-   exit
- fi
- if [ $OPTION = "--update-fonts" ]
- then
--  fc-cache -f
-+  echo "update-fonts is disabled in the nix package"
-   exit
- fi
- if [ $OPTION = "--uninstall" ]
- then
--  echo 'uninstalling cpufreqctl helper...'
--  rm /usr/bin/cpufreqctl
--  echo 'uninstalling policy...'
--  rm /usr/share/polkit-1/actions/konkor.cpufreq.policy
--  echo 'uninstalling fonts...'
--  rm -rf /usr/share/fonts/truetype/cpufreq
--  echo "done"
-+  echo "uninstall is disabled in the nix package"
-   exit
- fi
- if [ $OPTION = "--reset" ]
- then
--  echo 'reset to default values...'
--  dconf reset -f "/org/gnome/shell/extensions/cpufreq/"
-+  echo "reset is disabled in the nix package"
-   exit
- fi
