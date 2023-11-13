From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Mon, 13 Nov 2023 22:26:31 +0000
Message-ID: <260241.rc1391770660@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1391770660
X-GitHub-Login: JulienMalka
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

I feel that there is a chance for catastrophic failure here: this instruction is executed unconditionaly and might render the system unbootable if the option  `xbootldrMountPoint` is not specified properly or if the partition is not mounted.
