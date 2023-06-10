From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nixos-rebuild-specialisations: Fix
Date: Sat, 10 Jun 2023 16:51:48 +0000
Message-ID: <237069.c1585732991@nixpkgs.nixlore.dev>
In-Reply-To: <237069@nixpkgs.nixlore.dev>
References: <237069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237069#issuecomment-1585732991
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed for linux, but why does it fail on arm? @RaitoBezarius is this also due to disk handling changes?
> 
> ```
> machine # Installing for arm64-efi platform.
> machine # /nix/store/v25ypi8bj8ahg1l9vsba6mcyl12wp406-grub-2.06/sbin/grub-install: error: cannot find EFI directory.
> machine # /nix/store/18w2h1dx2ljd324kzddwr49v5s09aiay-install-grub.pl: installation of GRUB on /dev/vda failed: No such file or directory
> machine # warning: error(s) occurred while switching to the new configuration
> machine: output: 
> Test "Switch to the base system" failed with error: "command `nixos-rebuild switch` failed (exit code 1)"
> ```
> 
> (see ofborg, https://github.com/NixOS/nixpkgs/pull/237069/checks?check_run_id=14158223935)

Looks like a bug/problem in GRUB installer script again, I think. But of course, my disk changes could have make this bug "visible" again.

I assume the target for GRUB device should be `nodev` to make this work on UEFI, otherwise, it needs legacy boot.
