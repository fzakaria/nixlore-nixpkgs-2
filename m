From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2: broken by recent upgrade of python3Packages.awscrt
Date: Tue, 29 Jun 2021 20:55:18 +0000
Message-ID: <128665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128665
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`awscli2` fails to build.

**To Reproduce**
Steps to reproduce the behavior:
```shellsession
$ git describe
21.11-pre-7584-g520da1d00f2
$ nix-build -A awscli2 .
...
ERROR: Could not find a version that satisfies the requirement awscrt==0.11.13 (from awscli)
ERROR: No matching distribution found for awscrt==0.11.13
```
**Expected behavior**
`awscli2` should build.

**Additional context**

This fixes it:
```patch
diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index 0824a26855d..b52cc80b7b1 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -41,6 +41,7 @@ with py.pkgs; buildPythonApplication rec {
   };
 
   postPatch = ''
+    substituteInPlace setup.py --replace "awscrt==0.11.13" "awscrt>=0.11.13"
     substituteInPlace setup.py --replace "colorama>=0.2.5,<0.4.4" "colorama>=0.2.5"
     substituteInPlace setup.py --replace "cryptography>=3.3.2,<3.4.0" "cryptography>=3.3.2"
     substituteInPlace setup.py --replace "docutils>=0.10,<0.16" "docutils>=0.10"
```
**Notify maintainers**

@bhipple @davegallant

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4377.1b42ce6bead (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-20.09.4377.1b42ce6bead"`
 - channels(user): `"nixpkgs-21.11pre299363.e717ab43895"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128665
