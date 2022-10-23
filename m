From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Sun, 23 Oct 2022 07:14:08 +0000
Message-ID: <196817.rc1002653682@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1001940820@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1001940820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1002653682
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

> Would it be better to also change its name (for example, from `wine` to something like `winePackage`)? So that there is no "name conflict", and instead of needing to override it from `all-packages.nix` we can simply have `winePackage ? null`.

I am not sure, but lutris is overwritten like this in `all-packages.nix`: 
```
  lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris {
    wine = wineWowPackages.staging;
  };
  lutris = callPackage ../applications/misc/lutris/fhsenv.nix {
    buildFHSUserEnv = buildFHSUserEnvBubblewrap;
  };
  lutris-free = lutris.override {
    steamSupport = false;
  };
```
