From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 10 Jan 2026 02:55:07 +0000
Message-ID: <160923.c3731704554@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3731704554
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, what about this idea (I can draft a PR if people think it sounds good):

1. Have DEs do

```shell
export NIXOS_XDG_PORTAL_PATH="$PATH"
dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY ... NIXOS_XDG_PORTAL_PATH  # whatever DEs currently export minus PATH plus NIXOS_XDG_PORTAL_PATH
```

2. Make all the portals do something like

```
ExecStart=env PATH="${NIXOS_XDG_PORTAL_PATH:-$PATH}" /nix/store/.../xdg-desktop-portal-whatever
```

?

Are there use cases that this would break?
