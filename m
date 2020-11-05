From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combine results in non-reproducible derivation
Date: Thu, 05 Nov 2020 11:52:50 +0000
Message-ID: <102917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102917
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using `texlive.combine` results in non-reproducible derivation.

**To Reproduce**

Content of `tex.nix`:
```
{ nixpkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/4c817f9d6e6a4e6ddb0c51dcb093a8e70adaf5c4.tar.gz") {} }:
nixpkgs.texlive.combine {
    inherit (nixpkgs.texlive) scheme-small xpatch phonenumbers helvetic supertabular booktabs xtab xecjk;
  }
```

The SHA was master as of today 2020/11/5 12:45.

First

```
nix-build tex.nix
```

and then

```
nix-build --check tex.nix
```
results in

```
...
Wrapping './bin/tlshell' Warning: unknown shebang '/usr/bin/env wish' in '/nix/store/ssqlggvl0zvv5wldmybj80dj54kgbgv2-texlive-tlshell-56461/scripts/tlshell/tlshell.tcl'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
derivation '/nix/store/bsi2f3qjvzh3699jrhwmz7jp3scz5rb4-texlive-combined-2020.drv' may not be deterministic: output '/nix/store/fjb02b46nq25iaw1vq9139lz3a2sjw18-texlive-combined-2020' differs
error: build of '/nix/store/bsi2f3qjvzh3699jrhwmz7jp3scz5rb4-texlive-combined-2020.drv' failed
```

**Expected behavior**
Getting a reproducible derivation.

**Notify maintainers**
@vcunat @veprbl @lovek323 @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102917
