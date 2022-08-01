From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Mon, 01 Aug 2022 20:40:23 +0000
Message-ID: <174099.c1201697954@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1201697954
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running `dbus-update-activation-environment --systemd DISPLAY` in my login shell fixed the problem for me when I just have the `services.gnome.gnome-keyring` system service enabled.

@MaxSchlueter thanks for this, it sent me in the right direction.

There's actually a NixOS option [`services.xserver.updateDbusEnvironment`](https://search.nixos.org/options?channel=22.05&show=services.xserver.updateDbusEnvironment&from=0&size=50&sort=relevance&type=packages&query=updateDbusEnvironment), which will run `dbus-update-activation-environment --systemd --all` when the display manager logs you in if it's set to `true`. There are some desktop environments that set this option to `true` for you (including Gnome).

If you set it explicitly it should fix this issue, *unless* you've got an `~/.xsession` file. If that exists, it gets run before the code that would look for any defined sessions, which all get wrapped with a script that responds to this option.

In that case, one can run that same code like this:
```nix
{ pkgs, lib, ... }:

{
  services.xserver.displayManager.sessionCommands = ''
    ${lib.getBin pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all
  '';
}
```
