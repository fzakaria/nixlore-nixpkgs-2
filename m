From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Sat, 09 Oct 2021 23:19:28 +0000
Message-ID: <140046.c939375004@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-939375004
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting, this change has bigger ramifications:

>Ignore failure when the EFI System Partition cannot be found, when EFI variables cannot be written, or a different or newer boot loader is already installed. Currently only applies to random seed and update operations.

I think this would actually fix a case of NixOS installs failing on systems like... say the raspberry pi4, with u-boot ->efi-> `systemd-boot`. Currently that's not an option because without `--graceful`, the install fails because it can't access UEFI variables.

It seems like `graceful` might be ... too graceful?

I really don't get why `systemd` doesn't default to:
* warn and skip if the installed version is the same or older
* have a `--reinstall` flag to force reinstall
* leave `--graceful` the way it is

Seems like it would've allowed more appropriate, granular behavior.
