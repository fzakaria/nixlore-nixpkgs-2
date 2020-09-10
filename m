From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: remove hsmagick
Date: Thu, 10 Sep 2020 00:32:52 +0000
Message-ID: <97588.rc485994430@nixpkgs.nixlore.dev>
In-Reply-To: <97588.patch.82ede050d7ed@nixpkgs.nixlore.dev>
References: <97588@nixpkgs.nixlore.dev> <97588.patch.82ede050d7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97588#discussion_r485994430
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -6499,7 +6499,6 @@ broken-packages:
>    - hslogger-template
>    - hslogstash
>    - hsluv-haskell
> -  - hsmagick

This line being here marks `hsmagick` as broken.  This means that when `hackage2nix` runs the next time and regenerates the `pkgs/development/haskell-modules/hackage-packages.nix` file, the `hsmagick` derivation will have `broken = true` set.

However, if you remove this `hsmagick` line here, then the next time `hackage2nix` is run, it will generate the `hsmagick` derivation without `broken = true`, effectively marking it unbroken.

As it is, I don't think this PR is necessary.

-----------------------------------------------

Based on the title of this PR, it sounds like you want to completely stop the `haskellPackages.hsmagick` derivation from ever getting created.

I'm not sure that this functionality exists in the hackage2nix tooling.  In general, we expose all packages available from Hackage.  However, we leave a lot of the packages just marked `broken`.  It looks like `hsmagick` is currently marked broken, so I think the current situation should be alright, and this PR can probably be closed?
