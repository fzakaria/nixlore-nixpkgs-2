From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Tue, 10 Jan 2023 03:05:21 +0000
Message-ID: <157070.c1376663881@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1376663881
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I invite anyone to come up with a real-world use case for this function that isn't better solved by improving the options.

@roberth I find a need to modify configuration values produced by a module whenever I am patching a NixOS issue in my system configuration, but either a PR hasn't been merged yet or a general solution is not yet known. I think these examples meet your criteria because "improving the options" requires that a PR is merged to do that. Leaving our systems in a broken state while we wait for a PR to be merged or authored is not a good option.

## Example 1: Removing a kernel module

I have an ARM system that could not ~boot~ build because of the issue described in https://github.com/NixOS/nixpkgs/pull/207969. A NixOS module adds entries to `boot.initrd.availableKernelModules` that need to be made conditional instead. This PR has not yet merged, but one of the great features of NixOS is that I can incorporate it into my system anyway, _without forking `nixpkgs`_. Let's take a look at my patch module:
```nix
# Make TPM2 modules optional.
# See: https://github.com/NixOS/nixpkgs/pull/207969
{ nixpkgs, lib, config, pkgs, utils, ... }:
{
  # Mask the original module.
  disabledModules = [
    "system/boot/systemd/initrd.nix"
  ];

  # Reimport the module so that we can modify its config.
  imports = let
    module = (import "${nixpkgs}/nixos/modules/system/boot/systemd/initrd.nix" { inherit config lib pkgs utils; });
  in [
    # Remove tpm-tis and tpm-crb from availableKernelModules.
    (lib.recursiveUpdate module {
      # The 'content' in the path refers to a mkIf.
      config.content.boot.initrd.availableKernelModules = lib.remove "tpm-tis" (lib.remove "tpm-crb" module.config.content.boot.initrd.availableKernelModules);
    })
  ];

  # Add them back conditionally.
  boot.initrd.availableKernelModules = 
    lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_TIS") "tpm-tis" ++
    lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_CRB") "tpm-crb";
}
```
Some things that feel hacky:

- The responsible module has to be identified.
- The responsible module has to be disabled and manually reimported.
- The overridden attribute path includes `.content` to account for a `mkIf` in the implementation.

This is a little better than maintaining a fork, but it's brittle.

## Example 2: Fixing a boot script

I found that `boot.initrd.systemd` and `boot.loader.generationsDir` are currently incompatible (https://github.com/NixOS/nixpkgs/pull/209964). To fix it on my system, I modified [the `script` option of a systemd service](https://github.com/NixOS/nixpkgs/blob/9da5f12/nixos/modules/system/boot/systemd/initrd.nix#L473-L513). But this fix does not work in the general case, so I cannot expect it to be merged yet. Here it is:
```nix
# Fixes application of device tree overlays.
# TODO: See: https://github.com/NixOS/nixpkgs/pull/209964
{ config, lib, ... }:
{
  boot.initrd.systemd.services.initrd-nixos-activation.script = let
    cfg = config.boot.initrd.systemd;
  in lib.mkForce ''
    set -uo pipefail
    export PATH="/bin:${cfg.package.util-linux}/bin"

    # Figure out what closure to boot
    closure=
    for o in $(< /proc/cmdline); do
        case $o in
            init=*)
                IFS== read -r -a initParam <<< "$o"
                closure="$(dirname "$(readlink -m "/sysroot''${initParam[1]}")")"
                ;;
        esac
    done

    # Sanity check
    if [ -z "''${closure:-}" ]; then
      echo 'No init= parameter on the kernel command line' >&2
      exit 1
    fi

    # If we are not booting a NixOS closure (e.g. init=/bin/sh),
    # we don't know what root to prepare so we don't do anything
    if ! [ -x "/sysroot$closure/prepare-root" ]; then
      echo "NEW_INIT=''${initParam[1]}" > /etc/switch-root.conf
      echo "$closure does not look like a NixOS installation - not activating"
      exit 0
    fi
    echo 'NEW_INIT=' > /etc/switch-root.conf


    # We need to propagate /run for things like /run/booted-system
    # and /run/current-system.
    mkdir -p /sysroot/run
    mount --bind /run /sysroot/run

    # Initialize the system
    export IN_NIXOS_SYSTEMD_STAGE1=true
    exec chroot /sysroot $closure/prepare-root
  '';
}
```
This has a few problems:

- To change one line, I had to copy the entire script.
- Doing this requires reproducing every expression that's used in the value. In this case, the only expression used is `cfg`, but you can imagine a situation where a complex derivation is referenced in a part of the script.
- You can't tell at a glance what's been modified.
- If I update my system and this script has changed in `nixpkgs`, this module will quietly discard those changes.

## Option modifiers

To sidestep the ordering issue, we can give up the full power of functions, as mentioned earlier on this PR.

Example 1 could be addressed by introducing a function to remove list elements.

Example 2 could be improved by introducing a function to apply a patch file to an option value. This would strip the patch module down to only the operative change, and it would solve the problem of `nixpkgs` updates being clobbered.

## Module patches

However, patching an option value would break in situations where part of the diff contains an expression, like a patch to delete a line that contains Nix store path. In that situation, we are more interested in applying a patch to the module source itself. That capability would solve for both examples. Would such a patch approach partially solve the ordering issue?
