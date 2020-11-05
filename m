From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brotli: static build is broken
Date: Thu, 05 Nov 2020 18:59:54 +0000
Message-ID: <102957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102957
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The static build of `brotli` is broken.

**To Reproduce**

Steps to reproduce the behavior:
```console
$ nix build -f channel:nixos-20.09 pkgsStatic.brotli
builder for '/nix/store/qbs9w5kdqm5skiqn6cixiy3lp0qvfaak-brotli-1.0.9-x86_64-unknown-linux-musl.drv' failed with exit code 1; last 10 log lines:
  Perhaps you used the wrong -p or --strip option?
  The text leading up to this was:
  --------------------------
  |--- a/c/fuzz/test_fuzzer.sh
  |+++ b/c/fuzz/test_fuzzer.sh
  --------------------------
  File to patch: 
  Skip this patch? [y] 
  Skipping patch.
  1 out of 1 hunk ignored
[0 built (1 failed), 14.9 MiB DL]
error: build of '/nix/store/qbs9w5kdqm5skiqn6cixiy3lp0qvfaak-brotli-1.0.9-x86_64-unknown-linux-musl.drv' failed
```
**Expected behavior**

It builds.

**Screenshots**

See log output.

**Additional context**

In https://github.com/NixOS/nixpkgs/commit/347696a30b5bdb9747a4ecfb9e6f7903ca00775a the version was bumped but the patch was not adjusted.

**Notify maintainers**

@vcunat (+ author of https://github.com/NixOS/nixpkgs/commit/347696a30b5bdb9747a4ecfb9e6f7903ca00775a @freezeboy ?)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.73, NixOS, 20.09.1599.d105075a1fd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `""`
 - nixpkgs: `/etc/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsStatic.nix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102957
