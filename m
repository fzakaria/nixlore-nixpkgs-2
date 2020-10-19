From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `steam-run`: impossible to use opencl inside
Date: Mon, 19 Oct 2020 14:27:45 +0000
Message-ID: <101076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101076
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I can't find how to run a program that requires `opencl` inside a `steam-run` session, even if it works inside the host system.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable opencl, for example adding in NixOs:
```
hardware.opengl.enable = true;
hardware.opengl.extraPackages = with pkgs; [ intel-ocl ];
```
2. Check that `clinfo` detects your hardware:
```
$ nix-shell -p clinfo

[nix-shell:~]$ clinfo
Number of platforms                               1
  Platform Name                                   Intel(R) OpenCL
[...]
```
3. Build a `steam-run` with `clinfo`, and run it:
```
$ nix-build -E "with import <nixpkgs> {}; (steam.override {extraPkgs = pkgs: [ocl-icd clinfo]; }).run" 
/nix/store/jcj8g8nk5jkb515nmc3gzz3zch3xd341-steam-run

$ ./result/bin/steam-run clinfo
Number of platforms                               0

```
4. Observe that `clinfo` fails to detect hardware.

**Expected behavior**
I would expect `clinfo` to work in `steam-run`.

**Notify maintainers**
@jagajaga

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-unstable-21.03pre243968.2a35f664394, nixos-20.03.3002.773ef5ae783"`
 - channels(me): `"home-manager-20.03, nixos-unstable-21.03pre243434.e0759a49733"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam-run
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101076
