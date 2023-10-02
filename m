From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] auto-cpufreq: 2.1.0->2.2.0
Date: Mon, 02 Oct 2023 23:13:17 +0000
Message-ID: <258684.patch.0177e728f285@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/0177e728f2854637986e13059a58493a096f533e
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix    | 10 ++--
 .../system/auto-cpufreq/prevent-update.patch  | 46 +++++++++++++++++++
 2 files changed, 51 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index e24777dda894..71294dfe6135 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -12,13 +12,13 @@ python3Packages.buildPythonPackage rec {
   format = "pyproject";
 
   pname = "auto-cpufreq";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-cALWWcmT1fVOof4Kgsbs+TMKB2dBpUF5VpFU3JM20Uc=";
+    hash = "sha256-lwimP4+qRFNQN+uHSFJHdkXYREWGwtoEc7U+bN5TDcc=";
   };
 
   nativeBuildInputs = [ 
@@ -52,7 +52,7 @@ python3Packages.buildPythonPackage rec {
 
     # patch to prevent script copying and to disable install
     ./prevent-install-and-copy.patch
-     # patch to prevent update
+    # patch to prevent update
     ./prevent-update.patch
  ];
 
@@ -61,9 +61,9 @@ python3Packages.buildPythonPackage rec {
     substituteInPlace scripts/org.auto-cpufreq.pkexec.policy --replace "/opt/auto-cpufreq/venv/bin/auto-cpufreq" $out/bin/auto-cpufreq
 
     substituteInPlace auto_cpufreq/gui/app.py auto_cpufreq/gui/objects.py \
-      --replace-fail "/usr/local/share/auto-cpufreq/images/icon.png" $out/share/pixmaps/auto-cpufreq.png
+      --replace "/usr/local/share/auto-cpufreq/images/icon.png" $out/share/pixmaps/auto-cpufreq.png
     substituteInPlace auto_cpufreq/gui/app.py \
-      --replace-fail "/usr/local/share/auto-cpufreq/scripts/style.css" $out/share/auto-cpufreq/scripts/style.css
+      --replace "/usr/local/share/auto-cpufreq/scripts/style.css" $out/share/auto-cpufreq/scripts/style.css
 
     '';
 
diff --git a/pkgs/tools/system/auto-cpufreq/prevent-update.patch b/pkgs/tools/system/auto-cpufreq/prevent-update.patch
index 58aa742c5c20..4dbd2163e016 100644
--- a/pkgs/tools/system/auto-cpufreq/prevent-update.patch
+++ b/pkgs/tools/system/auto-cpufreq/prevent-update.patch
@@ -65,3 +65,49 @@ index db2b84d..0425338 100755
  
          elif completions:
              if completions == "bash":
+diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
+index e355ff3..a0e9c48 100755
+--- a/auto_cpufreq/core.py
++++ b/auto_cpufreq/core.py
+@@ -167,40 +167,8 @@ def app_version():
+             pass
+ 
+ def check_for_update():
+-    # returns True if a new release is available from the GitHub repo
++    pass
+ 
+-    # Specify the repository and package name
+-    # IT IS IMPORTANT TO  THAT IF THE REPOSITORY STRUCTURE IS CHANGED, THE FOLLOWING FUNCTION NEEDS TO BE UPDATED ACCORDINGLY
+-    # Fetch the latest release information from GitHub API
+-    latest_release_url = f"https://api.github.com/repos/AdnanHodzic/auto-cpufreq/releases/latest"
+-    try:
+-        latest_release = requests.get(latest_release_url).json()
+-    except (requests.exceptions.ConnectionError, requests.exceptions.Timeout,
+-            requests.exceptions.RequestException, requests.exceptions.HTTPError) as err:
+-        print ("Error Connecting to server!")
+-        return False
+-
+-    latest_version =  latest_release["tag_name"]
+-
+-    # Get the current version of auto-cpufreq
+-    # Extract version number from the output string
+-    output = check_output(['auto-cpufreq', '--version']).decode('utf-8')
+-    try:
+-        version_line = next((re.search(r'\d+\.\d+\.\d+', line).group() for line in output.split('\n') if line.startswith('auto-cpufreq version')), None)
+-    except AttributeError:
+-        print("Error Retrieving Current Version!")
+-        exit(1)
+-    installed_version = "v" + version_line
+-    #Check whether the same is installed or not
+-    # Compare the latest version with the installed version and perform update if necessary
+-    if latest_version == installed_version:
+-        print("auto-cpufreq is up to date")
+-        return False
+-    else:
+-        print(f"Updates are available,\nCurrent version: {installed_version}\nLatest version: {latest_version}")
+-        print("Note that your previous custom settings might be erased with the following update")
+-        return True
+-    
+ def new_update(custom_dir):
+     os.chdir(custom_dir)
+     print(f"Cloning the latest release to {custom_dir}")
