From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: patch go.mod, remove runVend
Date: Sat, 15 Aug 2020 06:24:43 +0000
Message-ID: <95485.rc470944707@nixpkgs.nixlore.dev>
In-Reply-To: <95485.patch.a5cb0d9a48b3@nixpkgs.nixlore.dev>
References: <95485@nixpkgs.nixlore.dev> <95485.patch.a5cb0d9a48b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95485#discussion_r470944707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
> @@ -15,10 +15,11 @@ buildGoModule rec {
>      sha256 = "045wjpq29dr0s48ns3a4p8pw1j0ssfcw6m91iim4pkrppj7bm2di";
>    };
>  
> -  runVend = true;
> -  vendorSha256 = "0c2sayg49b2rq3fnrbf741b6zy8byhwxlnxkhf5160gzqn6jy2rw";
> +  patches = [
> +    ./gomod.patch

Could you use fetchpatch here?

https://github.com/influxdata/telegraf/commit/a0d0c80c373dd1896d449e9f3534a157d78fc866.patch

This is the PR:

https://github.com/influxdata/telegraf/pull/7988
