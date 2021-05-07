From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpich: broken on mac
Date: Fri, 07 May 2021 02:53:52 +0000
Message-ID: <121978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121978
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
mpich is broken on mac

**To Reproduce**
`nix-build -A mpich`
from nixpkgs root.

**Expected behavior**

mpich installs

**Additional context**

d47f08d78521f0c0bd27e8fbae34590a27fda6af updated mpich, and made it require one of two communication backends (ucw or libfabric). Neither of these are currently successfully building on Darwin. libfabric appears to be the default, but it depends on a Linux-only package `numactl`, I'm not sure why ucw fails.

Maybe mpich builds without either of these?

**Notify maintainers**

@markuskowa

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121978
