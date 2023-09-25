From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qtile: 0.22.1 -> 0.23.0
Date: Mon, 25 Sep 2023 10:07:34 +0000
Message-ID: <257211.rc1335675553@nixpkgs.nixlore.dev>
In-Reply-To: <257211.patch.2fcf97398d9b@nixpkgs.nixlore.dev>
References: <257211@nixpkgs.nixlore.dev> <257211.patch.2fcf97398d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257211#discussion_r1335675553
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11041,9 +11039,7 @@ self: super: with self; {
>  
>    qtconsole = callPackage ../development/python-modules/qtconsole { };
>  
> -  qtile = callPackage ../development/python-modules/qtile {
> -    wlroots = pkgs.wlroots_0_15;
> -  };
> +  qtile = callPackage ../development/python-modules/qtile {};

```suggestion
  qtile = callPackage ../development/python-modules/qtile {
      wlroots = pkgs.wlroots_0_16;
  };
```
we should keep depending on wlroots_0_* as each new wlroots release comes with breaking changes
