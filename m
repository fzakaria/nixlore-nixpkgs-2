From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] aws-sam-cli: 1.53.0 -> 1.78.0
Date: Fri, 31 Mar 2023 08:41:59 +0000
Message-ID: <224039.patch.46d81ea6b632@nixpkgs.nixlore.dev>
In-Reply-To: <224039@nixpkgs.nixlore.dev>
References: <224039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224039/commits/46d81ea6b6323519e284f0b07692207c24a35135
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/aws-sam-cli/default.nix | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 3802e2ee1c74..6937f317ed70 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -5,11 +5,11 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.53.0";
+  version = "1.78.0";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    hash = "sha256-kIW+aGYuS+JgOMsPbeLgPSgLFNKLSqHaZ1CHpjs/IVI=";
+    hash = "sha256-zfNW0Uuo0w+JXkBdpErqLJIpGRlbrpWSrNYruRbSKS8=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -29,6 +29,9 @@ python3.pkgs.buildPythonApplication rec {
     watchdog
     typing-extensions
     regex
+    cfn-lint
+    ruamel-yaml
+    pyopenssl
   ];
 
   postFixup = if enableTelemetry then "echo aws-sam-cli TELEMETRY IS ENABLED" else ''
@@ -37,14 +40,6 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   patches = [
-    # Click 8.1 removed `get_terminal_size`, recommending
-    # `shutil.get_terminal_size` instead.
-    # (https://github.com/pallets/click/pull/2130)
-    ./support-click-8-1.patch
-    # Werkzeug >= 2.1.0 breaks the `sam local start-lambda` command because
-    # aws-sam-cli uses a "WERKZEUG_RUN_MAIN" hack to suppress flask output.
-    # (https://github.com/cs01/gdbgui/issues/425)
-    ./use_forward_compatible_log_silencing.patch
   ];
 
   # fix over-restrictive version bounds
@@ -56,13 +51,14 @@ python3.pkgs.buildPythonApplication rec {
       --replace "cookiecutter~=1.7.2" "cookiecutter>=1.7.2" \
       --replace "dateparser~=1.0" "dateparser>=0.7" \
       --replace "docker~=4.2.0" "docker>=4.2.0" \
-      --replace "Flask~=1.1.4" "Flask~=2.0" \
+      --replace "Flask<2.1" "Flask #" \
       --replace "jmespath~=0.10.0" "jmespath" \
       --replace "MarkupSafe==2.0.1" "MarkupSafe #" \
-      --replace "PyYAML~=5.3" "PyYAML #" \
+      --replace "PyYAML>=5.4.1,==5.*" "PyYAML #" \
       --replace "regex==" "regex #" \
       --replace "requests==" "requests #" \
-      --replace "typing_extensions==" "typing-extensions #" \
+      --replace "typing_extensions~=" "typing-extensions #" \
+      --replace "cfn-lint~=" "cfn-lint #" \
       --replace "tzlocal==3.0" "tzlocal #" \
       --replace "tomlkit==0.7.2" "tomlkit #" \
       --replace "watchdog==" "watchdog #"
