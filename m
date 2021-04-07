From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: how to get texdoc to work?
Date: Wed, 07 Apr 2021 19:14:01 +0000
Message-ID: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I would like to use texdoc but it does not work.
Things I tried: using texlive.combined.scheme-full as well as scheme-medium with 
```
    pkgFilter = (pkg:
      pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "core"
      || pkg.pname == "doc" || pkg.pname == "pgfplots");
```
 results in 
```
texdoc pgfplots
texdoc error: No texlive.tlpdb nor shipped tlpdb data found.
```

Trying 
```
  tl = pkgs.texlive.combine {
    inherit (pkgs.texlive) scheme-medium;
    # see nixpkgs/pkgs/tools/typesetting/tex/texlive/combine.nix
    pkgFilter = (pkg:
      pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "core"
      || pkg.tlType == "doc");
  };
```
does not work at all due to a collision
```
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/dgrfkd2kl5bzxjnkbkvzpx4wsz9nqmwk-texlive-combined-2020.drv' failed with exit code 25;
       last 1 log lines:
       > collision between `/nix/store/ghdsckyw0l0fhjwf7chpl3rns10psbpq-texlive-dvipdfmx.doc-56557/doc/man/man1/dvipdfmx.1' and `/nix/store/9w6mmym0qc9mwm2kx30p76p1x5zdm1yl-texlive-bin-2020-doc/doc/man/man1/dvipdfmx.1'
       For full logs, run 'nix log /nix/store/dgrfkd2kl5bzxjnkbkvzpx4wsz9nqmwk-texlive-combined-2020.drv'.
error: 1 dependencies of derivation '/nix/store/5wc2n4014h5zhxfdrlpnk6zmnvc16ys8-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i5yzv5jha91h8yvnw05aj9jpg0zphwp0-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vamlcjm19wrgdrmv58xdds52pvinvc53-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6z1gipicql3q4lwbv9cgchi79bvdk5hz-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j4pgfb2wqqrzcvd6nzwfqi9isayydnkm-nixos-system-pulse-21.05.20210405.3d1a771.drv' failed to build
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install a texlive scheme that should have a working texdoc
2. try texdoc command
3. texdoc error: No texlive.tlpdb nor shipped tlpdb data found.

**Expected behavior**
Open the pdf with the documentation of the package

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@veprbl 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05.20210405.3d1a771 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/nix/store/sz015sc0y6adpacafc4zs35wf8364c6a-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118757
