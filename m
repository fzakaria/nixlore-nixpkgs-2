From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git not found when trying to upgrade pubs
Date: Tue, 04 Aug 2020 14:24:36 +0000
Message-ID: <94663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94663
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm not sure this is the appropriate for this report. Sorry for the inconvenience if not and please let me know.)

**Describe the bug**
Trying to update the package pubs to the latest version (0.8.3), the build fails when running the tests because the command `git` cannot be found. I'm new to nix and I'm not sure if this can be fixed on the nix side or not. 

**To Reproduce**
Steps to reproduce the behavior:
1. Override the pubs package like so in a file default.nix:

```
  pubs083 = pubs.overridePythonAttrs (old: rec {
    version = "0.8.3";
    src = fetchFromGitHub {
      owner = "pubs";
      repo = "pubs";
      rev = "v{version}";
      sha256 = "0npgsyxj7kby5laznk5ilkrychs3i68y57gphwk48w8k9fvnl3zc";
    };

    patches = [ ];
  });
```

(I removed the patches because I believe they were applied upstream.)

2. Install with `nix-env -f default.nix -iA pubs083`

3. The following error appears during the test phase:

```
...
======================================================================
ERROR: test_git (tests.test_git.TestGitPlugin)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/pubs/plugs/git/git.py", line 44, in _gitinit
    self.shell('init')
  File "/build/source/pubs/plugs/git/git.py", line 81, in shell
    raise RuntimeError('The git plugin encountered an error when running the git command:\n' +
RuntimeError: The git plugin encountered an error when running the git command:
git -C /build/tmppalwuu58/pubs -c color.ui=always init

Returned output:
/bin/sh: git: not found
...
```

**Notify maintainers**
@gebner 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.09pre236721.840c782d507 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(guillaume): `""`
 - channels(root): `"nixos-20.09pre236721.840c782d507, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: pubs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94663
