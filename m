From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Fri, 21 Oct 2022 18:55:24 +0000
Message-ID: <196817.rc1002097263@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1001940820@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1001940820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1002097263
X-GitHub-Login: SuperSamus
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

I don't really get the point of being able to do that, because the point of Bottles is to use the Wine versions downloaded from the app, not the system one.
If someone wanted to use system Wine, it works with a Wine installed via `environment.systemPackages`.
And if someone _really_ needs to use a specific version of system Wine just for Bottles (which, I repeat, is probably downloadable from Bottles itself), they could still do `(bottles.overrideAttrs (oldAttrs: rec {propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [ myWine ];}))`.
