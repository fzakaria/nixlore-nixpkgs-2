From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 17 Mar 2023 15:09:58 +0000
Message-ID: <221604.c1473989401@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1473989401
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
Hi! Well, my system is built from scratch and only used  `environment.etc."xdg/user-dirs.defaults".text` to set these dirs up.

I noticed straighaway that Plasma5/Xorg and Firefox completely ignore them and try roll out the classic ones. I have no `~/.config/user-dirs.dirs` anywhere.

```
> find / -name *user-dirs.dirs 2>/dev/null

> find / -name *-dirs.dirs 2>/dev/null

> find / -name *user-dirs.defaults 2>/dev/null
/etc/xdg/user-dirs.defaults
/nix/store/qi2l4wmcbn9028ygg67ki25na4fnrl2l-xdg-user-dirs-0.18/etc/xdg/user-dirs.defaults
/nix/store/az0zrqjf97ghq2pr6pl5jrnyjxqlrqjb-system-path/etc/xdg/user-dirs.defaults
/nix/store/k41ai7pzpyz527ph6gbfvmxys6a2658f-etc-user-dirs.defaults
/nix/store/qmb47hssgmnq6gn1nx9vms3xjmrr2n5k-etc/etc/xdg/user-dirs.defaults
/nix/store/d41v4aznn6471flnjj6jwrhsvhkzb2s4-system-path/etc/xdg/user-dirs.defaults
/nix/store/gi0ds0p50sz50fr8vkw69ak4xrc94kpi-etc/etc/xdg/user-dirs.defaults
/nix/store/akps29rpvpic75a4s35rsj1qymbvr0mk-system-path/etc/xdg/user-dirs.defaults
/nix/store/n3221c413n88jvmfzb9y19pgmyb330k5-etc/etc/xdg/user-dirs.defaults
```

I am aware of a different syntax and meaning between user-dirs.defaults and user-dirs.dirs

I know about default precedence of PATH variable, you are correct that the leftmost on the string takes priority over all further and just tested it myself by cping two simple echo scripts into two locations with different outputs..

However, I dont understand then why the system simply ignores all in `/etc/xdg/user-dirs.defaults -> /etc/static/xdg/user-dirs.defaults -> /nix/store/k41ai7pzpyz527ph6gbfvmxys6a2658f-etc-user-dirs.defaults`

Just verified, the text is stored in Linux new-line format (0A).

Here is [my full env](https://0bin.net/paste/yVTZ4Jww#N1SgMdKg9VND0Gcl6Pwkr6JZyI+tOl3u25FOCT1EMe2).

Thanks!
