From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 06 Feb 2022 21:00:39 +0000
Message-ID: <158025.c1030913311@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030913311
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have narrowed it down, though not 100% sure.

I can lock (and unlock) with Swaylock installed with my nixos-config, as long as this config exists on my system:
```
programs.sway.enable = true;
```
I know it is this one when I test because I use `/run/current-system/sw/bin/swaylock` to when I run/test it.

Doesn't seem to matter if it's [swaylock-effects](https://search.nixos.org/packages?channel=21.11&show=swaylock-effects&from=0&size=50&sort=relevance&type=packages&query=swaylock-effects) or default `swaylock`.
I tested that supposition like so:
```
# nixos config:
  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [swaylock-effects];
  };
# bash output (`--clock` option doesn't exist in normal swaylock):
 $ /run/current-system/sw/bin/swaylock --help 2>&1 | grep clock
  --clock                          Show time and date.
```

If I _only_ keep the abovementioned `programs.sway.enable = true;` config, and I use the home-manager installed `~/.nix-profile/bin/swaylock`, it doesn't work.

So my research has given me two questions:
1. How could one make a test for this, like the [one you mentioned](https://github.com/NixOS/nixpkgs/pull/158027) @primeos?
2. Should I close this issue and re-open it with Home-Manager?

I have no idea where to go from here.
