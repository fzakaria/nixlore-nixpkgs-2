From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Tue, 22 Feb 2022 03:05:54 +0000
Message-ID: <160972.rc811542665@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc811411976@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc811411976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811542665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -8,8 +8,16 @@
> [...]
> +, systemdSupport ? stdenv.isLinux
> +, dbusSupport ? true
> +, trayEnabled ? dbusSupport
>  }:
>  
> +# sway's meson_options.txt does not include a "none" option for
> +# "sd-bus".  However if you choose "basu" and disable tray support, it
> +# will build without needing basu (neither at build time nor run time).

Hrm, well, the [reply](https://github.com/swaywm/sway/issues/6843#issuecomment-1047288761) was sort of "working as intended".

It looks like there are five possibilities not including `basu` which is not (currently) in nixpkgs:

1. libsystemd (and dbus) and tray=enabled
2. libsystemd (and dbus) and tray=disabled
3. tray=disabled
4. elogind (and dbus) and tray=enabled
5. elogind (and dbus) and tray=disabled

The last two possibilities are not (currently) supported by nixpkgs' sway derivation.

It might be the case that 2, 3, and 5 are equivalent (i.e. if sway uses the sd-bus only for the tray and not for anything else... I seem to recall the tray appearing at the same time as the sd-bus-provider, sometime around 1.5-1.6), but even if that happens to be true today it isn't something we can rely on being true in the future.

In my latest push I have:

1. Included a link to the sway maintainers' explanation in a comment in sway/default.nix
2. Rewritten the `-Dsd-bus-provider=` flag more compactly
3. Factored out a definition of `sd-bus-provider` so I could place that definition close to the `assert` that explains the whole situation up at the top of the file (otherwise somebody looking only at `mesonFlags` would think to themselves "what is this `basu` stuff?").

I think that if `elogindSupport` were to be added at some point in the future, an `else if` would be added to the `sd_bus_provider` definition and the `assert` line would change from

```
assert trayEnabled -> systemdSupport && dbusSupport;
```

to

```
assert trayEnabled -> (systemdSupport || elogindSupport) && dbusSupport;
```

or else to

```
assert trayEnabled -> dbusSupport;
assert dbusSupport -> systemdSupport || elogindSupport;
```

... since AFAICT the reason sway talks to systemd-logind is in order to get a connection to the correct dbus instance for the logged-in user.  I might be wrong about this.
