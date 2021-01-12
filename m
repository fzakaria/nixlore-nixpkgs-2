From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Tue, 12 Jan 2021 03:16:06 +0000
Message-ID: <108289.c758367058@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-758367058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also use the following:

```
  user-session = ${config.services.xserver.displayManager.defaultSession}
```

we could also do that in the [NixOS module](https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix) and assert that the default session is set like [tiny greeter does](https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/nixos/modules/services/x11/display-managers/lightdm-greeters/tiny.nix#L82-L89).

Regarding the readme, note that `services.xserver.windowManager.default = "awesome"` is deprecated. It should be replaced by `services.xserver.displayManager.defaultSession = "none+awesome"`.

That option is not strictly required – it is meant to set the pre-selected session in session chooser, which is done for GDM and LightDM using the [AccountsService API](https://github.com/NixOS/nixpkgs/blob/1e678a98d56003bb73e7fb22bcae7eeff0bc699e/nixos/modules/services/x11/display-managers/set-session.py#L79).

If the mini greeter does not have a session chooser than it does not make sense to set the option (unless using autologin, since it uses the same option to [force](https://github.com/NixOS/nixpkgs/blob/6bc94d149b0d44037d5384684cdc1906604f6653/nixos/modules/services/x11/display-managers/lightdm.nix#L59) the [autologin session](https://github.com/NixOS/nixpkgs/blob/b44e32988ca813628bd02ae422e99e9a80079410/nixos/modules/services/x11/display-managers/default.nix#L250-L257)).

So in the short term, I would propose adding the extra config in the mini NixOS module, and then later, make the greeter crawl `$XDG_DATA_DIRS` for `.session` files and choose one of them, instead of falling back to `default` session that might not exist.
