From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Mon, 25 Jan 2021 21:46:12 +0000
Message-ID: <110810.rc564065119@nixpkgs.nixlore.dev>
In-Reply-To: <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r564065119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29411,8 +29411,13 @@ in
> [...]
> -    stdenv = gcc10Stdenv;
> +  yuzu-mainline = import ../misc/emulators/yuzu {
> +    branch = "mainline";
> +    inherit pkgs;
> +  };
> +  yuzu-ea = import ../misc/emulators/yuzu {
> +    branch = "early-access";
> +    inherit pkgs;

```suggestion
    inherit (pkgs) libsForQt5 fetchFromGitHub;
```
