From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops-1.7: no longer builds on master and 21.05
Date: Fri, 18 Jun 2021 22:23:00 +0000
Message-ID: <127423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127423
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The nixops-1.7 package is failing to build on NixOS 21.05 after a recent upgrade to the python certifi package (PR #125996) enabled a test that fails with python2. The certifi package is an indirect dependency of nixops-1.7.

**To Reproduce**
The failing build can be viewed on hydra: https://hydra.nixos.org/build/145417618

**Expected behavior**
Ideally, the nixops-1.7 package will continue to build and remain available until a newer release of nixops is available.

**Notify maintainers**

@AmineChikhaoui @edolstra @rbvermaa

CC: @fabaff @dotlambda @adisbladis

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.git.729e236f7a0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

NOTE: nixops-1.7 is still available when running with the system configuration above. The failing build is visible on hydra, as described in the "To Reproduce" section above.

I plan to file a PR that will disable the python certifi tests for python2 in pkgs/development/python-modules/certifi/default.nix. The PR will probably need to be filed against staging and require a backport to 21.05, if accepted.

As the certifi tests were just enabled, removing them for python2 is unlikely to introduce new issues. The certifi library provides two functions: where() and contents(). The contents() function fails in python2. However, the where() function still seems to work and appears to be the function used by the python requests library (used by boto).

As a note, the underlying issue with python2 compatibility seems to predate the certifi version bump in PR #125996. The newer certifi is primarily an update to the certificate file:
```
$ git diff --numstat 2020.12.05 2021.05.30
1       1       LICENSE
1       1       certifi/__init__.py
230     298     certifi/cacert.pem
```
See comparison here: https://github.com/certifi/python-certifi/compare/2020.12.05...2021.05.30

Thanks to @dotlambda for helping me to better understand this issue on the NixOS Dev matrix yesterday.

Maintainer information:
```yaml
attribute: nixops
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127423
