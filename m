From: "Reed Riley" <reed@riley.engineer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auto-cpufreq: 1.9.5 -> 1.9.6
Date: Wed, 17 Aug 2022 00:35:39 +0000
Message-ID: <187047.patch.de3ec7b577e5@nixpkgs.nixlore.dev>
In-Reply-To: <187047@nixpkgs.nixlore.dev>
References: <187047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187047/commits/de3ec7b577e5d6114b7631efb50c998e88798e22
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix             |  4 ++--
 .../system/auto-cpufreq/prevent-install-and-copy.patch | 10 ++++------
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 3731e35c3b09..80505a81fc62 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
-  version = "1.9.5";
+  version = "1.9.6";
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-+8M7PJiJvfFAKYgN93R4NML9GQR989DRnJnv+j0sjUI=";
+    sha256 = "sha256-rT6OFM9hc9cx62xDV5aPebYgrZdWRkofL27l2HRSqTU=";
   };
 
   propagatedBuildInputs = with python3Packages; [
diff --git a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
index 300134f2cade..f96f67123652 100644
--- a/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
+++ b/pkgs/tools/system/auto-cpufreq/prevent-install-and-copy.patch
@@ -1,8 +1,8 @@
 diff --git a/auto_cpufreq/core.py b/auto_cpufreq/core.py
-index e0e0f42..51ba6f6 100644
+index 815fc88..ba0b4e8 100644
 --- a/auto_cpufreq/core.py
 +++ b/auto_cpufreq/core.py
-@@ -269,31 +269,13 @@ def get_current_gov():
+@@ -278,29 +278,13 @@ def get_current_gov():
  
  
  def cpufreqctl():
@@ -15,9 +15,7 @@ index e0e0f42..51ba6f6 100644
 -        pass
 -    else:
 -        # deploy cpufreqctl.auto-cpufreq script
--        if os.path.isfile("/usr/bin/cpufreqctl"):
--            shutil.copy(SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq")
--        else:
+-        if not os.path.isfile("/usr/bin/cpufreqctl.auto-cpufreq"):
 -            shutil.copy(SCRIPTS_DIR / "cpufreqctl.sh", "/usr/bin/cpufreqctl.auto-cpufreq")
 +    # scripts are already in the correct place
 +    pass
@@ -38,7 +36,7 @@ index e0e0f42..51ba6f6 100644
  
  
  def footer(l=79):
-@@ -329,99 +311,13 @@ def remove_complete_msg():
+@@ -336,99 +320,13 @@ def remove_complete_msg():
  
  
  def deploy_daemon():
