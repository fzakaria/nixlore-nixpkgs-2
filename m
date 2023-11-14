From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 16:54:23 +0000
Message-ID: <260241.rc1392922498@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1391770660@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1391770660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1392922498
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -325,9 +337,18 @@ def main() -> None:
> [...]
> -            print("could not sync @efiSysMountPoint@: {}".format(os.strerror(rc)), file=sys.stderr)
> +            print("could not sync @bootMountPoint@: {}".format(os.strerror(rc)), file=sys.stderr)
> +
> +        if "@bootMountPoint@" != "@efiSysMountPoint@":
> +            # Cleanup any entries in ESP if xbootldrMountPoint is set.
> +            # If the user later unsets xbootldrMountPoint, entries in XBOOTLDR will not be cleaned up
> +            # automatically, as we don't have information about the mount point anymore.
> +            cleanup_esp()

I cannot seem to find a single robust way to get the partition GUID. It might even turn out to be fragile and break existing setups.

Note that systemd-boot itself checks for the correct partition guid on an install or update. The only remaining case where this might fail is when a user on an existing setup sets `xbootldrMountPoint` to a mounted partition path that is not the XBOOTLDR partition and there is no systemd-boot install or update to be done. I've updated the config description to remind the users about expected mount points..
