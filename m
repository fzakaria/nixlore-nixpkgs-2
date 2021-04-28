From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] last-resort: init at 13.001
Date: Wed, 28 Apr 2021 12:32:23 +0000
Message-ID: <120729.rc622131519@nixpkgs.nixlore.dev>
In-Reply-To: <120729.rc622122215@nixpkgs.nixlore.dev>
References: <120729@nixpkgs.nixlore.dev> <120729.rc622122215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120729#discussion_r622131519
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/last-resort/default.nix b/pkgs/data/fonts/last-resort/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchurl }:
> +
> +let
> +  version = "13.001";
> +in fetchurl {
> +  name = "last-resort-${version}";

So, I pondered this: the repo is 'last-resort-font', but the font itself is called 'Last Resort'. nixpkgs doesn't seem to have a consistent pattern (in fact, if anything, it's the opposite: there are a lot of packages that add '-font' to the name attribute, and several where the name ends in '-font' but the attribute doesn't). Additionally, the paths within nixpkgs are sometimes inconsistent (e.g. `tewi-font` is in `pkgs/data/fonts/tewi`).

I'm not opposed to changing this, but do you have any kind of consistent pattern to propose?
