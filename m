From: "ItsLiyua" <ItsLiyua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: xdg-desktop-portal-gtk variant that doesn't pull in GSD/networkmanager/etc
Date: Sat, 05 Jul 2025 07:25:58 +0000
Message-ID: <229702.c3038346341@nixpkgs.nixlore.dev>
In-Reply-To: <229702@nixpkgs.nixlore.dev>
References: <229702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229702#issuecomment-3038346341
X-GitHub-Login: ItsLiyua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on reddit and this overlay seems to remove most of the gnome dependencies from `xdg-desktop-portal-gtk`:

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      xdg-desktop-portal-gtk = prev.xdg-desktop-portal-gtk.overrideAttrs (old: {
        buildInputs =
          old.buildInputs
          |> builtins.filter (e: e != prev.gnome-desktop)
          |> builtins.filter (e: e != prev.gnome-settings-daemon);
        mesonFlags = [ "-Dwallpaper=disabled" ];
      });
    })
  ];
}
```
