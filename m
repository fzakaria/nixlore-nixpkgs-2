From: "Donaim" <Donaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyclone-scheme: include binutils and libck
Date: Fri, 13 Nov 2020 13:50:58 +0000
Message-ID: <103700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103700
X-GitHub-Login: Donaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`cyclone` fails to compile programs due to missing runtime dependencies on `gcc` and `libck`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i cyclone`
2. `echo '(import (scheme write)) (display "test")' > test.scm` 
2. `cyclone test.scm`

**Expected behavior**
No errors during compilation

**Output**
(if no gcc installed along with cyclone)
`sh: gcc: command not found`

(if gcc is installed)
```console
/nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld: cannot find -lck
collect2: error: ld returned 1 exit status
```

**Additional context**
Manual compilation of `cyclone` compiler using `nix-shell` solved the issue for me, but I don't know how to modify the build expression.

**Notify maintainers**
@siraben 

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels($USER): `"nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103700
