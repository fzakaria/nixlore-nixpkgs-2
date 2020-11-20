From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2: broken by recent upgrade of python3Packages.colorama
Date: Fri, 20 Nov 2020 21:42:41 +0000
Message-ID: <104421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104421
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`awscli2` fails to build.

**To Reproduce**
Steps to reproduce the behavior:
`nix-build -A awscli2 '<nixpkgs>'`

**Expected behavior**
`awscli2` should build.

**Additional context**

> ERROR: Could not find a version that satisfies the requirement colorama<0.4.4,>=0.2.5 (from awscli==2.0.54) (from versions: none)
> ERROR: No matching distribution found for colorama<0.4.4,>=0.2.5 (from awscli==2.0.54)

This fixes it:
```diff
diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index e89df04e3bd..ccc7c9f3683 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -39,6 +39,7 @@ with py.pkgs; buildPythonApplication rec {
   };
 
   postPatch = ''
+    substituteInPlace setup.py --replace "colorama>=0.2.5,<0.4.4" "colorama>=0.2.5"
     substituteInPlace setup.py --replace "cryptography>=2.8.0,<=2.9.0" "cryptography>=2.8.0"
     substituteInPlace setup.py --replace "docutils>=0.10,<0.16" "docutils>=0.10"
     substituteInPlace setup.py --replace "ruamel.yaml>=0.15.0,<0.16.0" "ruamel.yaml>=0.15.0"
```
I think `awscli` (version 1) is affected by the same problem.

**Notify maintainers**

@bhipple @davegallant

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.03.3274.d488daf8504 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-20.03.3274.d488daf8504"`
 - channels(user): `"nixpkgs-21.03pre253282.26803925aa4"`
 - nixpkgs: `$USER/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: awscli2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104421
