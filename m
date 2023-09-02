From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing/driver: Copy cross fix from `modules/misc/nixpkgs.nix`
Date: Sat, 02 Sep 2023 20:42:23 +0000
Message-ID: <250318.rc1313983720@nixpkgs.nixlore.dev>
In-Reply-To: <250318.rc1299342584@nixpkgs.nixlore.dev>
References: <250318@nixpkgs.nixlore.dev> <250318.rc1299342584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250318#discussion_r1313983720
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -175,7 +175,7 @@ in
>    };
>  
>    config = {
> -    _module.args.hostPkgs = config.hostPkgs;
> +    _module.args.hostPkgs = config.hostPkgs.__splicedPackages;

In theory yes, but might be low impact.
