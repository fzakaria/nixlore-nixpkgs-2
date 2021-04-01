From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-review darwin build fails on master
Date: Thu, 01 Apr 2021 10:35:20 +0000
Message-ID: <118227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118227
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
trying to build nixpkgs-review on master I get the following error
```
error: --- Error --- nix-daemon
builder for '/nix/store/a9g7rpbcma7icafk1rl0w9l832710hrx-nix-2.4pre20210326_dd77f71.drv' failed with exit code 2; last 10 log lines:
      + nix-env -f '<nixpkgs>' -u foo
      upgrading 'foo-2.0pre1' to 'foo-2.0'
      this derivation will be built:
        /private/tmp/nix-build-nix-2.4pre20210326_dd77f71.drv-0/nix-test/tests/remote-store/store/jkjqjldr021zpj8ggq18v3m5p7i0q58y-foo-2.0.drv
      building '/private/tmp/nix-build-nix-2.4pre20210326_dd77f71.drv-0/nix-test/tests/remote-store/store/jkjqjldr021zpj8ggq18v3m5p7i0q58y-foo-2.0.drv'...
      error: unexpected EOF reading a line

             … while waiting for the build environment to initialize (previous messages: )
      + kill -9 63659
  make: *** [mk/lib.mk:106: tests/remote-store.sh.test] Error 1
error: --- Error -------------------------- nix-build
1 dependencies of derivation '/nix/store/2acgm5qg13lj3r3qvr9bf4r1ky97405z-nixpkgs-review-2.5.0.drv' failed to build

```
**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@Mic92 sorry to bother with this. Unfortunately I don't know enough about nixpkgs-review to make a fix. If you have an idea of how to fix this, I would be happy to try.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"darwin, home-manager, nixpkgs-21.03pre269485.a58a0b5098f, nixpkgs-unstable-21.03pre269485.a58a0b5098f"`
 - channels(raphael): `"darwin, home-manager, nixpkgs-21.05pre272788.870dbb751f4, nixpkgs-unstable-21.05pre272788.870dbb751f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
running on master on this commit
```
commit 34bc549bfc31ff64a922af52e8c552aad9c655a4 (upstream/master, origin/master, origin/HEAD, master)
Author: zowoq <59103226+zowoq@users.noreply.github.com>
Date:   Wed Mar 31 16:52:08 2021 +1000

    cri-tools: add phase hooks
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
Let me know if you need more details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118227
