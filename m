From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin stdenv is broken on staging
Date: Wed, 12 Jan 2022 21:50:49 +0000
Message-ID: <154810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154810
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[Every recent staging PR](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+base%3Astaging) that has had OfBorg test Darwin builds has failed while bootstrapping.  This means that it's not possible to see whether PRs will break Darwin builds or not.  Errors I've seen are

#### x86_64-darwin

```
output '/nix/store/ynngj9vlnl6q5bd5v63yrhpvx4vwq48n-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/5p5pncjap0kax6jzsh5jxq2nz5h75b7y-zstd-1.5.1
  /nix/store/m4vzwxx1qvvbpslisljzz35xx0n5ay3w-libunistring-0.9.10
  /nix/store/x7x5s166m6dn6vanr0zcwm9pkrprvsbg-libidn2-2.3.2
```

#### aarch64-darwin

```
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/is8fadziysa55wpq1dppzhv5yhlhhm6n-coreutils-9.0.tar.xz
error: builder for '/nix/store/vzjacfky07pxd09w1dlz0abylmnv075z-coreutils-9.0.drv' failed with exit code 1;
```

### Notify maintainers

@NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154810
