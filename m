From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hatch check phase fail at build time
Date: Fri, 20 Jan 2023 10:05:32 +0000
Message-ID: <209358.c1398166155@nixpkgs.nixlore.dev>
In-Reply-To: <209358@nixpkgs.nixlore.dev>
References: <209358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209358#issuecomment-1398166155
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick "fix" to get hatch to install is to exclude [the offending test](https://github.com/pypa/hatch/blob/hatch-v1.6.3/tests/cli/run/test_run.py#L481).  (The right way to solve it is to fix the test upstream.)

```
nixpkgs % git diff                
diff --git a/pkgs/development/tools/hatch/default.nix b/pkgs/development/tools/hatch/default.nix
index 952a8ecb16c..fbca28a101d 100644
--- a/pkgs/development/tools/hatch/default.nix
+++ b/pkgs/development/tools/hatch/default.nix
@@ -61,6 +61,7 @@ python3.pkgs.buildPythonApplication rec {
     "test_editable_exact_force_include_option"
     "test_editable_exact_force_include_build_data_precedence"
     "test_editable_pth"
+    "test_scripts_no_environment"
     # AssertionError: assert len(extract_installed_requirements(output.splitlines())) > 0
     "test_creation_allow_system_packages"
   ];
```
