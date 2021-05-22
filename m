From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Sat, 22 May 2021 17:50:38 +0000
Message-ID: <123376.c846442272@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-846442272
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit (a lot) of investigating, I seem to be running into *three* separate bugs with the latest unstable ISO:

1. The bug that sparked this issue: some files with a timestamp of 1970-01-01 (the UNIX epoch) are [copied into](https://github.com/NixOS/nixpkgs/blob/fc9a86afb02c76e432743e145021ddd188345286/nixos/modules/installer/cd-dvd/iso-image.nix#L418) the ISO's ESP, but because it's a FAT filesystem and the DOS epoch is 1980-01-01, those timestamps get interpreted as 2098-01-01, which then breaks GRUB because of the commit @hyperfekt pointed out (specifically, the bug seems to occur if the `\EFI` folder has a timestamp [above 2^31](https://en.wikipedia.org/wiki/Year_2038_problem)). An immediate solution would be to either patch GRUB as suggested, or to make sure those timestamps are set correctly.
2. A bug introduced by 20d0824b150492d4b484954c64aad9f24656c130, where `$root` gets set to the wrong device in some circumstances. AFAIK @samueldr is looking into fixing this.
3. The font bug I mentioned is caused by [this GRUB commit](https://git.savannah.gnu.org/cgit/grub.git/commit/?id=829329bddb2c3e623270cc634cc9ab32e6455fe7): the font used in the default theme is [too large](https://github.com/NixOS/nixos-artwork/blob/488c22aad523c709c44169d3e88d34b4691c20dc/bootloader/grub2-installer/fonts.sh#L18), which causes the check in that commit to fail for me because the default EFI video mode is 640x480. Possible fixes include reverting that commit, downsizing the font (the largest size that works for me is 15), setting `gfxmode` to include a better video mode (something like `1024x768,auto` works for me), or disabling the theme by default.
