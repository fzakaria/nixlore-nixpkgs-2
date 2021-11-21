From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: set default wallpaper
Date: Sun, 21 Nov 2021 20:17:49 +0000
Message-ID: <122992.c974888729@nixpkgs.nixlore.dev>
In-Reply-To: <122992@nixpkgs.nixlore.dev>
References: <122992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122992#issuecomment-974888729
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be nice to install the Nix-themed or sway-themed wallpaper depending on whether we're running on NixOS or not, but I have no strong preference.

Yeah, by default I'd prefer the upstream default from Sway though as I don't really like downstream patches/changes when avoidable. However, I don't know how other community members feel about this and unfortunately we don't have any formal guidelines (at least AFAIK).

Anyway, the implementation is fine but I don't really like this approach for the following reasons:
- It adds an additional option to the NixOS module and IMO `defaultWallpaper` doesn't seem relevant enough (but who knows, maybe many users would like such an option to more easily refer to dynamic Nix store paths)
- It hardcodes `fill` and always applies the wallpaper to all outputs (e.g. I use different wallpapers per monitor but that might be an uncommon approach - then again it e.g. makes a lot of sense if the monitors have different resolutions).
  - Note: This isn't an issue for the default but it makes the option less flexible/useful.
- It links to the wallpaper via `/etc/sway/wallpaper` which doesn't feel right to me.
- It might unexpectedly override user-defined wallpapers if they include `/etc/sway/config.d/*` (it's of course fixable by setting `defaultWallpaper` to `null` but I'd like to avoid that).

> Feel free to merge whichever one and close the other.

@Synthetica9 so if you're fine with it I'd prefer to go with https://github.com/NixOS/nixpkgs/pull/122995. It's not perfect either but it seems good enough to me for now.
