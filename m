From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rhvoice: 1.6.0 -> 1.8.0
Date: Sun, 16 Jan 2022 16:55:40 +0000
Message-ID: <155237.patch.9dceec2c7b38@nixpkgs.nixlore.dev>
In-Reply-To: <155237@nixpkgs.nixlore.dev>
References: <155237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155237/commits/9dceec2c7b381ad932b12fe70975dc2342c4cc12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RHVoice/RHVoice/releases/tag/1.8.0
---
 pkgs/applications/audio/rhvoice/default.nix   |  4 ++--
 .../audio/rhvoice/honor_nix_environment.patch | 19 ++++++++++++-------
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
index f72b8404104a..af2ce6ae25ba 100644
--- a/pkgs/applications/audio/rhvoice/default.nix
+++ b/pkgs/applications/audio/rhvoice/default.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "rhvoice";
-  version = "1.6.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "RHVoice";
     repo = "RHVoice";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-5iq+St/fqGMeJu2XaiCmgzBpxqE9IQLnKlfZErd1fPs=";
+    hash = "sha256-G5886rjBaAp0AXcr07O0q7K1OXTayfIbd4zniKwDiLw=";
   };
 
   patches = [
diff --git a/pkgs/applications/audio/rhvoice/honor_nix_environment.patch b/pkgs/applications/audio/rhvoice/honor_nix_environment.patch
index 1c0c9d3ee45e..fed5a2ea5e1d 100644
--- a/pkgs/applications/audio/rhvoice/honor_nix_environment.patch
+++ b/pkgs/applications/audio/rhvoice/honor_nix_environment.patch
@@ -1,17 +1,22 @@
 diff --git a/SConstruct b/SConstruct
-index b29168f..d507b95 100644
+index 3ad4d9a..fb02365 100644
 --- a/SConstruct
 +++ b/SConstruct
-@@ -93,6 +93,8 @@ def CheckWiX(context):
+@@ -94,11 +94,8 @@ def CheckWiX(context):
+     return result
  
  def get_spd_module_dir():
-     env = Environment()
-+    env.PrependENVPath("PATH", os.environ["PATH"])
-+    env["ENV"]["PKG_CONFIG_PATH"]=os.environ["PKG_CONFIG_PATH"]
-     return env.ParseConfig("pkg-config speech-dispatcher --variable=modulebindir", passthru)
+-    env = Environment()
+-    try:
+-        return env.ParseConfig("pkg-config speech-dispatcher --variable=modulebindir", passthru)
+-    except:
+-        return False
++    # cannot write to ${speechd}/libexec/speech-dispatcher-modules
++    return os.path.join(os.environ["out"], "libexec/speech-dispatcher-modules")
  
  def validate_spd_version(key,val,env):
-@@ -202,9 +204,9 @@ def create_base_env(user_vars):
+     m=re.match(r"^\d+\.\d+",val)
+@@ -208,9 +205,9 @@ def create_base_env(user_vars):
      env_args["package_name"]="RHVoice"
      env_args["CPPDEFINES"]=[("RHVOICE","1")]
      env=Environment(**env_args)
