From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: patch go.mod, remove runVend
Date: Sat, 15 Aug 2020 07:48:26 +0000
Message-ID: <95485.rc470951023@nixpkgs.nixlore.dev>
In-Reply-To: <95485.rc470944707@nixpkgs.nixlore.dev>
References: <95485@nixpkgs.nixlore.dev> <95485.rc470944707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95485#discussion_r470951023
X-GitHub-Login: zowoq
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

Builds with patch, generates the same `vendorSha256`.
