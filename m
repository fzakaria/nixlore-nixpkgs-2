From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/grub: Fixes to allow flicker-free boot, themes and bug fixes
Date: Thu, 25 Apr 2024 21:56:44 +0000
Message-ID: <220263.rc1580177486@nixpkgs.nixlore.dev>
In-Reply-To: <220263.patch.1d416595adfc@nixpkgs.nixlore.dev>
References: <220263@nixpkgs.nixlore.dev> <220263.patch.1d416595adfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220263#discussion_r1580177486
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -699,7 +747,7 @@ in
>  
>        boot.loader.grub.extraPrepareConfig =
>          concatStrings (mapAttrsToList (n: v: ''
> -          ${pkgs.coreutils}/bin/cp -pf "${v}" "@bootPath@/${n}"
> +          ${pkgs.coreutils}/bin/install -Dp "${v}" "${efi.efiSysMountPoint}/"${escapeShellArg n}

@samueldr This reads like it will break `mirroredBoots`.

[`boot.loader.efi.efiSysMountPoint`](https://search.nixos.org/options?channel=23.11&show=boot.loader.efi.efiSysMountPoint&from=0&size=50&sort=relevance&type=packages&query=efiSysMountPoint) appears to be a variable that must not be read if `mirroredBoods` is used (because then, there may be multiple [`boot.loader.grub.mirroredBoots.*.efiSysMountPoint`](https://search.nixos.org/options?channel=23.11&show=boot.loader.efi.efiSysMountPoint&from=0&size=50&sort=relevance&type=packages&query=efiSysMountPoint)s that all need to be handled instead).

`efi.efiSysMountPoint` is apparently only read in 1 place: To initialise `boot.loader.grub.mirroredBoots.*.efiSysMountPoint` if `mirroredBoots` are not explicitly defined:

https://github.com/NixOS/nixpkgs/blob/dd37924974b9202f8226ed5d74a252a9785aedf8/nixos/modules/system/boot/loader/grub/grub.nix#L708-L709



But with this change, you're switching to read `efi.efiSysMountPoint` directly, unconditionally.

This seems to directly undo the intention by @Frostman, in the commit that last touched this line: https://github.com/NixOS/nixpkgs/commit/7144b9ac5417c6e74af41fd3c6cad8e20ffc369c

> Fix boot.loader.grub.extraFiles when used with mirroredBoots
>
> Substitute `@bootPath@` in `boot.loader.grub.extraPrepareConfig` script same way as it's done for `boot.loader.grub.extraEntries` option.

Was the `@bootPath@` usage actually wrong, or did you just care about the usage of `-D` and `escapeShellArg`?

If yes, `@bootPath@` should probably be added back.

Also, I think there should be a comment on `efi.efiSysMountPoint` to say that it should not be read, because code written against it will not work with `mirroredBoots`. Where "not work" means "break" if the value is != any of the `mirroredBoots` one, and otherwise mean "silently act on only one of the ESPs, thus removing the benefits of `mirroredBoots` (system may not come back if one of the mirrored devices breaks)".
