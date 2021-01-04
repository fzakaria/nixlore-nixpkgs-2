From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.withPackages doesn't work when embedding python in C
Date: Mon, 04 Jan 2021 23:26:01 +0000
Message-ID: <108434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108434
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`python3.withPackages` does not correctly set the python path when embedding a python interpreter in a C program.  The created site-packaged directory is not added to python's `sys.path`. This issue is specific to embedding python---`sys.path` correctly includes the site-packages directory when run directly from the python executable: `python -c 'import sys; print(sys.path)`.

**To Reproduce**

I built a example based on [python's embedding docs](https://gist.github.com/nbren12/81ba7810250b1b1c008c11574dc15a3b).

Clone this [gist](https://gist.github.com/nbren12/81ba7810250b1b1c008c11574dc15a3b) and run `nix-build`. 

**Expected behavior**

The check proceeds correctly and succeeds at import `cffi`.

**Notify maintainers**

@FRidh @bennofs @adisbladis 

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(noah): `"home-manager-20.09, nixpkgs-20.09.2405.e065200fc90"`
 - nixpkgs: `/Users/noah/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108434
