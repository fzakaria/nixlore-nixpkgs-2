From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPv6 capabilities causes impurity in nix build
Date: Sat, 20 Nov 2021 18:18:09 +0000
Message-ID: <146781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146781
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nix build outcome depends on IPv6 build system (linux) capabilities!

In particular, some `python39Packages.sanic` test fails when being built on NixOS machine with:
```nix
{
  boot.kernelParams = [ "ipv6.disable=1" ];
  networking.enableIPv6 = false;
}
```
Whereas, NixOS machine with IPv6 enabled passes the test and thus produces build result without errors.

### Steps To Reproduce

With flakes: `nix build github:nixos/nixpkgs/64065d76f434457073f5d255a3246658119e08ed#python39Packages.sanic`.
Without flakes: `nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/64065d76f434457073f5d255a3246658119e08ed.tar.gz '<nixpkgs>' -A python39Packages.sanic`.

### Expected behavior
nix build must be reproducible and not affected by network capabilities (except fetching sources/cache).

### Screenshots
```
FAILED tests/test_request.py::test_ipv6_address_is_not_wrapped - OSError: [Er...
  
  Results (136.18s):
      1073 passed
         1 failed
           - tests/test_request.py:127 test_ipv6_address_is_not_wrapped
         1 skipped
        16 deselected
```
### Additional context
 #146682 revealed the issue.

### Metadata
```console
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/nix/store/j72l7w8hk7ihn758mq19q8a1d0v0xfsy-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.sanic
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146781
