From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 00:18:47 +0000
Message-ID: <161788.c1097419850@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097419850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [_should_ is the important part](https://i.ckie.dev/EhzI3U3.mp4)
> 
> (I wanted to reinstall fully so I could test that button out but it won't even let me get that far this time, alas..)

The settings show only English layout is available, so alt-space will do nothing. It looks like Calamares does not actually add the selected keyboard layout to system – it just seems to set it inside the app.

----

>  "No desktop" has no screenshot.

Also no description. It would be nice to add something like “This is a bare-bones configuration. Use it headlessly or just install one of the dozens available window managers later.”

> Does it even make sense to offer install of GRUB on a GPT disk (with EFI bootloader) and the other way?

Reading https://nixos.org/manual/nixos/stable/#sec-installation-installing, `nixos-generate-config` should default to systemd-boot when booted in UEFI mode so, if the installer does not, it sounds like a regression.

> When selecting "Erase disk" the swap option should default to "with Hibernation" for best desktop user experience (upstream feature)

A swap file option would be nice too. It was non-trivial to get it working with encryption:

- https://github.com/jtojnar/nixfiles/commit/d29ff905e462feb1a68c7f5430f9c1863bcc41df
- https://github.com/jtojnar/nixfiles/commit/fd3a99d496d89fba337e8c96d7da2fab653f2219
- https://github.com/jtojnar/nixfiles/commit/0e5bb16daa596c9c908fd8fe2bd365dfebae1058

> NixOS specific parts of the installer are not translated (maybe we want to translate them to match Calamares, or offer just english?)

Also https://github.com/calamares/calamares/issues/1922

------

Do we have some place to add “nice-to-have”s?

- Ability to edit the generated config before starting the installation.
- Ability to enter Git repo (or a flake) and have the installer use the config from it.
