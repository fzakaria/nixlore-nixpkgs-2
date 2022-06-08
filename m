From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Wed, 08 Jun 2022 10:27:40 +0000
Message-ID: <173613.rc892191165@nixpkgs.nixlore.dev>
In-Reply-To: <173613.rc892012984@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.rc892012984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r892191165
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -607,6 +607,7 @@ mapAliases ({
>    iops = throw "iops was removed: upstream is gone"; # Added 2022-02-06
>    iproute = iproute2; # moved from top-level 2021-03-14
>    ipsecTools = throw "ipsecTools has benn removed, because it was no longer maintained upstream"; # Added 2021-12-15
> +  itch-setup = throw "itch-setup has benn removed, use itch instead"; # Added 2022-06-02

`itch-setup` was previously wrapped by `steam-run`, but now it's not anymore since it's only supposed to be run by `itch` (which is already wrapped) and not standalone.
Doing this change would mean having to make the changes necessary to be usable standalone, either building it from source (already tried, I failed), `autoPatchelf`, or wrapping it with `steam-run` again. (Also, I would need to put the executable in `$out/bin`, except for the first option.)
All of this means making `itch-setup` a derivation (again), instead of a simple `fetchZip`.
I really don't think that it's something worth doing with `itch-setup`. Yes, it's the "official" method for installing Itch, but what's the point of installing an installer of a program (which, by the way, puts it in `$HOME`), when you could install said program directly? Especially with Nix, where you are supposed to put everything in the package store.
