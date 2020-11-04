From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: fix absent /proc during runAsRoot
Date: Wed, 04 Nov 2020 07:27:58 +0000
Message-ID: <102725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102725
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chroot environment under mnt had /dev and /sys via bind mounts,
but nothing setting up /proc. The `--mount-proc` argument to unshare
defaults to /proc, which is outside of the chroot envirnoment.

###### Motivation for this change

A recent combination of coreutils/glibc seems to rely on `/proc` during copy for some edge cases, for example, copying a readonly directory. This use case can occur when copying from the store. Motivating test cases:
```nix
let
  pkgs = import <nixpkgs> {};

  testScript = ''
    set -x
    [ -e /proc/mounts ] && cat /proc/mounts
    cd /
    id
    pwd
    mkdir -p a/b
    chmod 555 -R a
    cp -r a a2
    set +x
  '';
in
{
  vm = pkgs.vmTools.runInLinuxVM (
    pkgs.runCommand "test-run-in-linux-vm" {} testScript
  );

  dockerWithProc = pkgs.dockerTools.buildImage {
    name = "test-docker-with-proc";
    runAsRoot = ''
      [ -e /proc/mounts ] || ${pkgs.utillinux}/bin/mount -t proc proc /proc
    '' + testScript;
  };

  dockerWithoutProc = pkgs.dockerTools.buildImage {
    name = "test-docker-without-proc";
    runAsRoot = testScript;
  };
}

```
On current master, `vm` and `dockerWithProc` should build while `dockerWithoutProc` should fail with:
```
cp: setting permissions for 'a2': Operation not supported
```
After this change, all cases are expected to pass.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102725
base-commit: ea161a63070ee425a1937a2d49d2557ca0f88d4f
