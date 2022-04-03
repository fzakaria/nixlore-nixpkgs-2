From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gef: missing dependency
Date: Sun, 03 Apr 2022 08:35:43 +0000
Message-ID: <167012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167012
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gef expects `readelf` from `binutils` to be in path. The wrapper does not ensure that this is the case.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `gef`
2. don't install `binutils`
3. start `gef`

### Expected behavior
No error messages and full functionality

### Screenshots
```
nixos@ctf ~> gef phash 
Reading symbols from phash...
(No debugging symbols found in phash)
Traceback (most recent call last):
  File "/nix/store/8xmhbcjzm8yyxif7xrhb097awrspqz9j-gef-2022.01/share/gef/gef.py", line 11614, in <module>
    reset()
  File "/nix/store/8xmhbcjzm8yyxif7xrhb097awrspqz9j-gef-2022.01/share/gef/gef.py", line 190, in reset
    gef.setup()
  File "/nix/store/8xmhbcjzm8yyxif7xrhb097awrspqz9j-gef-2022.01/share/gef/gef.py", line 11542, in setup
    self.reinitialize_managers()
  File "/nix/store/8xmhbcjzm8yyxif7xrhb097awrspqz9j-gef-2022.01/share/gef/gef.py", line 11537, in reinitialize_managers
    self.session = GefSessionManager()
  File "/nix/store/8xmhbcjzm8yyxif7xrhb097awrspqz9j-gef-2022.01/share/gef/gef.py", line 11430, in __init__
    self.constants[constant] = which(constant)
  File "/nix/store/8xmhbcjzm8yyxif7xrhb097awrspqz9j-gef-2022.01/share/gef/gef.py", line 1738, in which
    raise FileNotFoundError(f"Missing file `{program}`")
FileNotFoundError: Missing file `readelf`
Python Exception <class 'KeyError'>: ('gef.readline_compat',)
(gdb)
```
### Additional context
It's probably quite rare to write a configuration with `gef` and without `binutils` but I happened to do it!

### Notify maintainers

@freax13

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.20220330.1063244`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/etc/nix/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167012
