From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: allow use without a disk image
Date: Thu, 16 Feb 2023 01:53:03 +0000
Message-ID: <206839.c1432356949@nixpkgs.nixlore.dev>
In-Reply-To: <206839@nixpkgs.nixlore.dev>
References: <206839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206839#issuecomment-1432356949
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for diskless VMs. You can already kind of achieve that through the use of `useDefaultFilesystems` like so:

```nix
{ config, pkgs, lib, ... }:
{
  virtualisation.vmVariant = {
    virtualisation.useDefaultFilesystems = false;

    virtualisation.diskImage = "/dev/null";

    virtualisation.fileSystems = {
      "/" = {
        fsType = "tmpfs";
      };
    };
  };
}
```

But using `/dev/null` for `diskImage` is a hack, so the changes here make sense.

We should preserve the (slightly awkward) `optionalAttrs` + `//` dance for building `fileSystems` though as that lets users override entries for default filesystems with `useDefaultFilesystems` disabled. (`mkIf` still generates values in that case that would replace user-provided definitions at `mkVMOverride` priority.) Unless I've overlooked something and the `mkIf`-based version from this PR also works with that?

---

Also small correction, I've only done `virtualisation.useDefaultFilesystems`, not all of `virtualisation.fileSystems`. :slightly_smiling_face:
