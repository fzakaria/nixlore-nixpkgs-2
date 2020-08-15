From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: patch go.mod, remove runVend
Date: Sat, 15 Aug 2020 07:53:12 +0000
Message-ID: <95485.rc470951393@nixpkgs.nixlore.dev>
In-Reply-To: <95485.rc470944707@nixpkgs.nixlore.dev>
References: <95485@nixpkgs.nixlore.dev> <95485.rc470944707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95485#discussion_r470951393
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

Looks this patch breaks FreeBSD now.... https://app.circleci.com/pipelines/github/influxdata/telegraf/1327/workflows/6b7efed4-74fb-45bf-a3c7-2978f9bdf5bb/jobs/62496

However I think this should be good enough for nixpkgs.
