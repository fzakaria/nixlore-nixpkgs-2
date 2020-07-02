From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-zstandard fails to install
Date: Thu, 02 Jul 2020 16:38:01 +0000
Message-ID: <92075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92075
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to create a Python derivation with the `zstandard` package fails with a "collision" error message (written below).

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to create a nix shell with such a Python derivation by executing the command `nix-shell -p 'python38.withPackages(p: with p; [ zstandard ])'`

**Expected behavior**
A shell containing a Python with the `zstandard` module importable and functional.

**Screenshots**
The following is printed when I execute the command in step 1:
```$ nix-shell -p 'python38.withPackages(p: with p; [ zstandard ])'
these derivations will be built:
  /nix/store/y8rkdg9d85ncnaz5ykycgicym8m53crs-python3-3.8.3-env.drv
these paths will be fetched (0.94 MiB download, 5.67 MiB unpacked):
  /nix/store/fdc7zi9sk8jlmw0rshcb585xawxb2r5m-bash-interactive-4.4-p23-dev
  /nix/store/x4gd806afbgx0ag1jf8y7blzrrhiyx8q-bash-interactive-4.4-p23
building '/nix/store/y8rkdg9d85ncnaz5ykycgicym8m53crs-python3-3.8.3-env.drv'...
collision between `/nix/store/j5w6bhaba6p6in8qz763gkz259424r53-python3.8-zstd-1.4.5.1/lib/python3.8/site-packages/zstd.cpython-38-x86_64-linux-gnu.so' and `/nix/store/6jm2lbix0paw38ydvnpjlrqlgyf463n4-python3.8-zstandard-0.13.0/lib/python3.8/site-packages/zstd.cpython-38-x86_64-linux-gnu.so'
builder for '/nix/store/y8rkdg9d85ncnaz5ykycgicym8m53crs-python3-3.8.3-env.drv' failed with exit code 25
error: build of '/nix/store/86fq7sfdw8jgi76kp6yfn5i26s4rshhf-bash-interactive-4.4-p23.drv', '/nix/store/y8rkdg9d85ncnaz5ykycgicym8m53crs-python3-3.8.3-env.drv' failed
```
**Additional context**
This seems to be because `zstandard` module derivation includes the unrelated `zstd` module derivation and they both vendor different versions of the underlying zstd library.

**Notify maintainers**
@arnoldfarkas

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-39-generic, Ubuntu, 20.04 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(<username>): `"nixpkgs-20.09pre232692.7db146538e4"`
 - nixpkgs: `/home/<username>/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92075
