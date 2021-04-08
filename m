From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ps2epsi can't find its ps support file
Date: Thu, 08 Apr 2021 20:01:23 +0000
Message-ID: <118848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118848
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to run `ps2epsi foo.ps` fails because the binary in
`/nix/store/2pnnyyqmc6b5fxhgphlwc0nhdzbcj6xa-ghostscript-9.53.3/bin/ps2epsi`
fails to find
`/nix/store/2pnnyyqmc6b5fxhgphlwc0nhdzbcj6xa-ghostscript-9.53.3/share/ghostscript/9.53.3/lib/ps2epsi.ps`
because it instead looks at the path
`/nix/store/2pnnyyqmc6b5fxhgphlwc0nhdzbcj6xa-ghostscript-9.53.3/bin/ps2epsi.ps` that doesn't  exist.
This used to work some months (years?) ago. I'm not sure when exactly the behavior appeared. It is possible that other binaries are affected, or that my environment somehow affected this.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a PS file, e.g. with
`echo " Hello World " | convert -background lightblue  -fill blue  -pointsize 72 text:- -trim +repage -border 100 x.ps`
2. Try to run `ps2epsi` on it:
`ps2epsi x.ps`

Workaround: if you copy the binary and its support files to the current directory and invoke it with `./ps2epsi x.ps` the thing works.

**Expected behavior**
A file `x.epsi` is created with the same content, as Embedded PostScript, and no error, that can be viewed with e.g. `gv x.epsi`

**Screenshots**

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.25, NixOS, 20.09.3588.d395190b24b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3588.d395190b24b"`
 - channels(fare): `"alpha, devel, fare"`
 - nixpkgs: `/home/fare/src/fare/nixpkgs`
```
The ghostscript package is actually built from `nixpkgs-unstable` at 54c1e44240d.

Note that the root channel installs ghostscript 9.52, which doesn't work either, for a different reason, with a weird error at a later stage, shortly after successfully reading the file at `/nix/store/p07a74cpr56b946cq7rgh262ypjqb39q-ghostscript-9.52/share/ghostscript/9.52/lib/ps2epsi.ps`, complaining while interpreting postscript code that outfile is undefined.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118848
