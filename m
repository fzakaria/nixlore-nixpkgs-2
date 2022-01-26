From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix error output
Date: Wed, 26 Jan 2022 15:44:24 +0000
Message-ID: <155054.c1022326027@nixpkgs.nixlore.dev>
In-Reply-To: <155054@nixpkgs.nixlore.dev>
References: <155054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155054#issuecomment-1022326027
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gen[0]` is not always None, it should contain the name of the profile specified with the `--profile-name`/`-p` option when the generation was created with `nixos-rebuild`. `gen[0]` is None only if the option was not specified and thus the generation was created under the default system profile.

d6354030fa3542a6d604c3206b731f666be36485 handles this case and prints `default profile` instead of `profile 'None'`.

Quoting the `nixos-rebuild` man page:

> `--profile-name,  -p`
>
> Instead of using the Nix profile /nix/var/nix/profiles/system to keep track of the current and previous system configurations, use /nix/var/nix/profiles/system-profiles/_name_. When you use GRUB 2, for every system profile created with this flag, NixOS will create a submenu named “NixOS - Profile 'name'” in GRUB’s boot menu, containing the current and previous configurations of this profile.
>
> For instance, if you want to test a configuration file named test.nix without affecting the default system profile, you would do:
>
> `$ nixos-rebuild switch -p test -I nixos-config=./test.nix`
>
> The new configuration will appear in the GRUB 2 submenu “NixOS - Profile 'test'”.
