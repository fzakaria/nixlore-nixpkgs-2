From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 08 Jul 2023 17:47:10 +0000
Message-ID: <160923.c1627438735@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1627438735
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Atemu and @lilyinstarlight. Calling `dbus-update-activation-environment --systemd --all` does seem to fix everything with `xdgOpenUsePortal` enabled.

I'm not certain, but I *think* there might be an underlying issue in the home-manager sway module. From what I can tell, the NixOS module creates `/etc/sway/config.d/nixos.conf` that contains `exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP`, but since my configuration is part of home-manager this config never actually gets executed.

On the other hand, home-manager *does* automatically include the following at the end of the config:

```
exec "/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/bin/dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP XDG_SESSION_TYPE NIXOS_OZONE_WL; systemctl --user start sway-session.target"
```

So it sounds like both the NixOS and home-manager sway modules might not be adding all the necessary environment variables to this list? Presumably the `XDG_DATA_DIRS` and `PATH` ones?

Out of curiosity, is there any issue with just using `--all` instead of listing each variable? Would it be worth updating the NixOS module to use that instead?
