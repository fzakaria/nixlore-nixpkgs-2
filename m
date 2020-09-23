From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: r-modules/generic-builder.nix does not run tests, contrary to code comment
Date: Wed, 23 Sep 2020 16:58:38 +0000
Message-ID: <98575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98575
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In `pkgs/development/r-modules/generic-builder.nix` we find:
```
  checkPhase = ''
    # noop since R CMD INSTALL tests packages
  '';
```
but this is not actually true; when building any package one doesn't see the output of running `R CMD check <r-cmd-build-output.tar.gz>`

**To Reproduce**

nix-build -A rPackages.lenses '\<nixpkgs\>' --pure

**Expected behavior**

We should see the output of running R CMD check, i.e.
```
 ... lots of other checks ...
* checking tests ...
  Running 'testthat.R'
 OK
* checking PDF version of manual ... OK
* DONE

Status: OK
```
**Notify maintainers**

@peti

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rPackages
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98575
