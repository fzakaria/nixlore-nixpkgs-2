From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Sat, 22 Oct 2022 20:01:48 +0000
Message-ID: <196817.rc1002569836@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1001940820@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1001940820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1002569836
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27163,9 +27163,7 @@ with pkgs;
>  
>    bonzomatic = callPackage ../applications/editors/bonzomatic { };
>  
> -  bottles = callPackage ../applications/misc/bottles {
> -    wine = wineWowPackages.minimal;

> I don't really get the point of being able to do that, because the point of Bottles is to use the Wine versions downloaded from the app, not the system one. If someone wanted to use system Wine, it works with a Wine installed via `environment.systemPackages`. And if someone _really_ needs to use a specific version of system Wine just for Bottles (which, I repeat, is probably downloadable from Bottles itself), they could still do `(bottles.overrideAttrs (oldAttrs: rec {propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [ myWine ];}))`.

I don't really like to have wine as a system package in my case and anyway the nix provided wine can still be useful to someone, for example the bottles vaniglia(stock wine) runner is not currently updated to wine 7.19, and they don't update them very frequently, also the nix provided wine is different from the bottles provided one because it includes many [dependencies](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/emulators/wine/base.nix) that can be useful to run different software. In general you can have more compatibility just by enabling one package.

Also, the official flatpak does include wine by default and the aur package makes it optional.
Considering that it can be useful, and it is listed as an optional dependency by bottles, it makes sense to at least have it as an optional option that doesn't require too much thinkering for the user to be enabled.
