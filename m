From: "Reed Riley" <reed@riley.engineer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] auto-cpufreq: 1.7.1 -> 1.9.5
Date: Wed, 17 Aug 2022 00:35:38 +0000
Message-ID: <187047.patch.99dbbd767773@nixpkgs.nixlore.dev>
In-Reply-To: <187047@nixpkgs.nixlore.dev>
References: <187047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187047/commits/99dbbd767773c6ee63ea5a996be37d38a0690fa1
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix    |  18 ++-
 .../auto-cpufreq/fix-version-output.patch     |  34 +++--
 .../prevent-install-and-copy.patch            | 139 +++++++-----------
 .../auto-cpufreq/remove-service-venv.patch    |  15 ++
 4 files changed, 106 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/tools/system/auto-cpufreq/remove-service-venv.patch

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index b72ee7a6911f..3731e35c3b09 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -2,16 +2,21 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
-  version = "1.7.1";
+  version = "1.9.5";
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1r27ydv258c6pc82za0wq8q8fj0j3r50c8wxc6r7dwr6wx8q3asx";
+    sha256 = "sha256-+8M7PJiJvfFAKYgN93R4NML9GQR989DRnJnv+j0sjUI=";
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
@@ -25,15 +30,18 @@ python3Packages.buildPythonPackage rec {
 
     # patch to prevent script copying and to disable install
     ./prevent-install-and-copy.patch
+
+    # patch to remove venvs from the service file
+    ./remove-service-venv.patch
   ];
 
   postInstall = ''
     # copy script manually
-    cp ${src}/scripts/cpufreqctl.sh $out/bin/cpufreqctl.auto-cpufreq
+    cp scripts/cpufreqctl.sh $out/bin/cpufreqctl.auto-cpufreq
 
     # systemd service
     mkdir -p $out/lib/systemd/system
-    cp ${src}/scripts/auto-cpufreq.service $out/lib/systemd/system
+    cp scripts/auto-cpufreq.service $out/lib/systemd/system
     substituteInPlace $out/lib/systemd/system/auto-cpufreq.service --replace "/usr/local" $out
   '';
 
diff --git a/pkgs/tools/system/auto-cpufreq/fix-version-output.patch b/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
index 69293a4c3dc2..e2663419353a 100644
--- a/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
+++ b/pkgs/tools/system/auto-cpufreq/fix-version-output.patch
@@ -1,37 +1,45 @@
+diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
+index faf86c6..e0e0f42 100644
 --- a/auto_cpufreq/core.py
 +++ b/auto_cpufreq/core.py
-@@ -68,32 +68,8 @@ dist_name = distro.id()
+@@ -114,26 +114,8 @@ except PermissionError:
  
  # display running version of auto-cpufreq
  def app_version():
 -
--    print("auto-cpufreq version:")
+-    print("auto-cpufreq version: ", end="")
 -
 -    # snap package
 -    if os.getenv("PKG_MARKER") == "SNAP":
--        print(getoutput("echo Snap: $SNAP_VERSION"))
+-        print(getoutput("echo \(Snap\) $SNAP_VERSION"))
 -    # aur package
 -    elif dist_name in ["arch", "manjaro", "garuda"]:
 -        aur_pkg_check = call("pacman -Qs auto-cpufreq > /dev/null", shell=True)
 -        if aur_pkg_check == 1:
--            print(
--                "Git commit:",
--                check_output(["git", "describe", "--always"]).strip().decode(),
--            )
+-            print(get_formatted_version())
 -        else:
 -            print(getoutput("pacman -Qi auto-cpufreq | grep Version"))
 -    else:
 -        # source code (auto-cpufreq-installer)
 -        try:
--            print(
--                "Git commit:",
--                check_output(["git", "describe", "--always"]).strip().decode(),
--            )
+-            print(get_formatted_version())
 -        except Exception as e:
 -            print(repr(e))
 -            pass
 +    print("auto-cpufreq version: @version@")
 +    print("Git commit: v@version@")
  
- 
- def app_res_use():
+ # return formatted version for a better readability
+ def get_formatted_version():
+diff --git a/setup.py b/setup.py
+index e0c97e7..f95c014 100644
+--- a/setup.py
++++ b/setup.py
+@@ -23,7 +23,6 @@ setup(
+         "dev_template": "{tag}+{sha}",
+         "dirty_template": "{tag}+{sha}.post{ccount}.dirty"
+     },
+-    setup_requires=["setuptools-git-versioning"],
+     description="Automatic CPU speed & power optimizer for Linux",
+     long_description=readme,
+     author="Adnan Hodzic",
diff --git a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
index 41bd3dc5916e..300134f2cade 100644
--- a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
+++ b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
@@ -1,8 +1,8 @@
 diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
-index 83d0d64..04b5035 100644
+index e0e0f42..51ba6f6 100644
 --- a/auto_cpufreq/core.py
 +++ b/auto_cpufreq/core.py
-@@ -204,35 +204,13 @@ def get_current_gov():
+@@ -269,31 +269,13 @@ def get_current_gov():
  
  
  def cpufreqctl():
@@ -16,13 +16,9 @@ index 83d0d64..04b5035 100644
 -    else:
 -        # deploy cpufreqctl.auto-cpufreq script
 -        if os.path.isfile("/usr/bin/cpufreqctl"):
--            shutil.copy(
--                SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq"
--            )
+-            shutil.copy(SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq")
 -        else:
--            shutil.copy(
--                SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq"
--            )
+-            shutil.copy(SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq")
 +    # scripts are already in the correct place
 +    pass
  
@@ -42,7 +38,7 @@ index 83d0d64..04b5035 100644
  
  
  def footer(l=79):
-@@ -276,76 +254,13 @@ def remove_complete_msg():
+@@ -329,99 +311,13 @@ def remove_complete_msg():
  
  
  def deploy_daemon():
@@ -51,29 +47,58 @@ index 83d0d64..04b5035 100644
 -    # deploy cpufreqctl script func call
 -    cpufreqctl()
 -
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
+-    # turn off bluetooth on boot
+-    bluetooth_disable()
 -
 -    auto_cpufreq_stats_path.touch(exist_ok=True)
 -
 -    print("\n* Deploy auto-cpufreq install script")
--    shutil.copy(
--        SCRIPTS_DIR / "auto-cpufreq-install.sh", "/usr/bin/auto-cpufreq-install"
--    )
+-    shutil.copy(SCRIPTS_DIR / "auto-cpufreq-install.sh", "/usr/bin/auto-cpufreq-install")
 -
 -    print("\n* Deploy auto-cpufreq remove script")
 -    shutil.copy(SCRIPTS_DIR / "auto-cpufreq-remove.sh", "/usr/bin/auto-cpufreq-remove")
 -
+-    # output warning if gnome power profile is running
+-    gnome_power_detect_install()
+-    gnome_power_svc_disable()
+-
+-    # output warning if TLP service is detected
+-    tlp_service_detect()
+-
+-    call("/usr/bin/auto-cpufreq-install", shell=True)
+-
+-
+-def deploy_daemon_performance():
+-    print("\n" + "-" * 21 + " Deploying auto-cpufreq as a daemon (performance) " + "-" * 22 + "\n")
+-
+-    # check that performance is in scaling_available_governors
+-    with open("/sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors") as available_governors:
+-        if "performance" not in available_governors.read():
+-            print("\"performance\" governor is unavailable on this system, run:\n"
+-                    "sudo sudo auto-cpufreq --install\n\n"
+-                    "to install auto-cpufreq using default \"balanced\" governor.\n")
+-
+-    # deploy cpufreqctl script func call
+-    cpufreqctl()
+-
+-    # turn off bluetooth on boot
+-    bluetooth_disable()
+-
+-    auto_cpufreq_stats_path.touch(exist_ok=True)
+-
+-    print("\n* Deploy auto-cpufreq install script")
+-    shutil.copy(SCRIPTS_DIR / "auto-cpufreq-install.sh", "/usr/bin/auto-cpufreq-install")
+-
+-    print("\n* Deploy auto-cpufreq remove script")
+-    shutil.copy(SCRIPTS_DIR / "auto-cpufreq-remove.sh", "/usr/bin/auto-cpufreq-remove")
+-
+-    # output warning if gnome power profile is running
+-    gnome_power_detect_install()
+-    gnome_power_svc_disable_performance()
+-
+-    # output warning if TLP service is detected
+-    tlp_service_detect()
+-
 -    call("/usr/bin/auto-cpufreq-install", shell=True)
 +    # prevent needless copying and system changes
 +    pass
@@ -89,20 +114,14 @@ index 83d0d64..04b5035 100644
 -
 -    print("\n" + "-" * 21 + " Removing auto-cpufreq daemon " + "-" * 22 + "\n")
 -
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
+-    # turn on bluetooth on boot
+-    bluetooth_enable()
+-
+-    # output warning if gnome power profile is stopped
+-    gnome_power_rm_reminder()
+-    gnome_power_svc_enable()
+-
+-    # run auto-cpufreq daemon remove script
 -    call("/usr/bin/auto-cpufreq-remove", shell=True)
 -
 -    # remove auto-cpufreq-remove
@@ -122,47 +141,3 @@ index 83d0d64..04b5035 100644
  
  def gov_check():
      for gov in get_avail_gov():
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
diff --git a/pkgs/tools/system/auto-cpufreq/remove-service-venv.patch b/pkgs/tools/system/auto-cpufreq/remove-service-venv.patch
new file mode 100644
index 000000000000..7454cc5ffd7d
--- /dev/null
+++ b/pkgs/tools/system/auto-cpufreq/remove-service-venv.patch
@@ -0,0 +1,15 @@
+diff --git a/scripts/auto-cpufreq.service b/scripts/auto-cpufreq.service
+index 3362723..aa95fba 100644
+--- a/scripts/auto-cpufreq.service
++++ b/scripts/auto-cpufreq.service
+@@ -5,9 +5,7 @@ After=network.target network-online.target
+ [Service]
+ Type=simple
+ User=root
+-WorkingDirectory=/opt/auto-cpufreq/venv
+-Environment=PYTHONPATH=/opt/auto-cpufreq
+-ExecStart=/opt/auto-cpufreq/venv/bin/python /opt/auto-cpufreq/venv/bin/auto-cpufreq --daemon
++ExecStart=/usr/local/bin/auto-cpufreq --daemon
+ Restart=on-failure
+ 
+ [Install]
