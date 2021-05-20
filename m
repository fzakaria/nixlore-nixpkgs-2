From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvisor does not build
Date: Thu, 20 May 2021 09:42:16 +0000
Message-ID: <123785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123785
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The gvisor nixpkg does not build.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `NIXPKGS_ALLOW_INSECURE=1 nix-shell -p gvisor`
2. Observe build failure.

**Expected behavior**
The gvisor nixpkg should build.

**Actual behavior**
```
--- FAIL: TestChown (0.00s)
    os_unix_test.go:58: gid: 100
    os_unix_test.go:70: groups:  [65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 100]
    os_unix_test.go:73: chown /tmp/_Go_TestChown247357846 -1 65534: chown /tmp/_Go_TestChown247357846: invalid argument
--- FAIL: TestFileChown (0.00s)
    os_unix_test.go:101: gid: 100
    os_unix_test.go:113: groups:  [65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 100]
    os_unix_test.go:116: fchown /tmp/_Go_TestFileChown961687549 -1 65534: chown /tmp/_Go_TestFileChown961687549: invalid argument
--- FAIL: TestLchown (0.00s)
    os_unix_test.go:153: gid: 100
    os_unix_test.go:168: groups:  [65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 100]
    os_unix_test.go:171: lchown /tmp/_Go_TestLchown4903150642 -1 65534: lchown /tmp/_Go_TestLchown4903150642: invalid argument

- snip -

FAIL
go tool dist: Failed: exit status 1
builder for '/nix/store/j73bxflk0b6s20j3am9xm432829zpvqw-go-1.14.15.drv' failed with exit code 1
cannot build derivation '/nix/store/7pvqk52kpjgjqp6rx46brnc369vqgd3a-gvisor-2019-11-14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7pvqk52kpjgjqp6rx46brnc369vqgd3a-gvisor-2019-11-14.drv' failed
```
**Additional context**
I'm trying to use gvisor in conjunction with CRI-O.

**Notify maintainers**

@andrew-d

**Metadata**
```
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72-microsoft-standard-WSL2, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(thomas): `"nixos-21.05pre290520.a39809ade01, nixpkgs"`
 - nixpkgs: `/home/thomas/.nix-defexpr/channels/nixpkgs`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- gvisor
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123785
