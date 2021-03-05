From: "KonradKuznicki" <KonradKuznicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go test broken, cannot find crt1.o and crti.o
Date: Fri, 05 Mar 2021 18:14:45 +0000
Message-ID: <115205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115205
X-GitHub-Login: KonradKuznicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
running go test  results in error 
```
 go test                           
# runtime/cgo
/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
```

**To Reproduce**
Steps to reproduce the behavior:
1. install go 1.16 or 1.5.8
2. run go test in go project
3. see the error

**Expected behavior**
go test runs without errors

**Additional context**
go build works perfectly

**Notify maintainers**
@zowoq 

**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev
copying path '/nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3368.16fc9eb7364 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3368.16fc9eb7364, nixos-unstable-21.05pre273435.0aeba64fb26"`
 - channels(k2): `"nixos-20.09.3124.2118cf551b9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115205
