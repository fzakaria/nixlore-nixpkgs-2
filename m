From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixops / python2.7-cffi fails to build on unstable
Date: Sun, 10 Jan 2021 16:56:06 +0000
Message-ID: <108964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108964
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Can't build `nixops` on nixos-unstable due to build error in `python2.7-cffi`
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. `git checkout nixos-unstable`
2. `nix-build . -A pkgs.nixops`

Alternately:
2. `nix-build . -A pkgs.python2Packages.cffi`

Alternately, if you are already on the latest `nixos-unstable`
1. `nix-shell -p nixops`

**Expected behavior**
Build should succeed.

**Screenshots**
```
testing/cffi0/test_verify2.py::test_arithmetic_in_cdef
  /build/cffi-1.14.4/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8f5c8caex68dfdccc' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_passing_large_list
  /build/cffi-1.14.4/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2a9aab6xd8ac7f7f' might overwrite older definitions
    % (self.verifier.get_module_name()))

-- Docs: https://docs.pytest.org/en/latest/warnings.html
= 32 failed, 1908 passed, 96 skipped, 1 deselected, 4 xfailed, 200 warnings in 538.72 seconds =
builder for '/nix/store/7591wry4fp0m6da1jxxr1993rxkpxisp-python2.7-cffi-1.14.4.drv' failed with exit code 1
error: build of '/nix/store/7591wry4fp0m6da1jxxr1993rxkpxisp-python2.7-cffi-1.14.4.drv' on 'ssh://bob@m5' failed: builder for '/nix/store/7591wry4fp0m6da1jxxr1993rxkpxisp-python2.7-cffi-1.14.4.drv' failed with exit code 1
builder for '/nix/store/7591wry4fp0m6da1jxxr1993rxkpxisp-python2.7-cffi-1.14.4.drv' failed with exit code 1
cannot build derivation '/nix/store/7gfy8pcl9nzmfyyjqiff5hpfnnld5z9j-python2.7-cryptography-3.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hiqwi24i9vk3vzfxw0awnfq7xz3fidy3-python2.7-PyJWT-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rwwc11fdnwdwpglv7ryhc6akmc2djycl-python2.7-urllib3-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjf8909746qci0i2snwhb149n84zy36f-python2.7-adal-1.2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zdnwxyny3ryy98wk3q9vddddzvzha5g8-python2.7-botocore-1.19.51.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4fw99l9i1h6nkl9var5jzpsap2z32anc-python2.7-requests-2.25.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vhm9skck8fj9fzlkybx48asiw0yf9win-nixops-1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vhm9skck8fj9fzlkybx48asiw0yf9win-nixops-1.7.drv' failed

real    9m9.912s
user    0m0.523s
sys     0m0.158s
```
**Additional context**

Given that Python2 is deprecated, but Nixops 2.0 is not ready, yet, I'm not sure whether it's worth trying to fix `python2Modules.cffi` or work around it somehow until nixops can be upgraded.

Related issues:
- Python2 migration #101964
- Nixops testing #97166
- Nixops 2.0 NixOS/nixops#1242

**Notify maintainers**

cffi: @domenkozar @lnl7

nixops: @aminechikhaoui @eelco @rob @domenkozar

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.84, NixOS, 21.03.git.6ea2fd15d88 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.03pre208171.2e8fc97dbfa"`
 - nixpkgs: `/etc/nixos/aij/unstable`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
    - pkgs.nixops
    - pkgs.python2Packages.cffi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108964
