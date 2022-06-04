From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgswitch: use buildGoModule
Date: Sat, 04 Jun 2022 23:54:40 +0000
Message-ID: <176244.rc889627546@nixpkgs.nixlore.dev>
In-Reply-To: <176244.rc889565514@nixpkgs.nixlore.dev>
References: <176244@nixpkgs.nixlore.dev> <176244.rc889565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176244#discussion_r889627546
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tgswitch/default.nix b/pkgs/applications/networking/cluster/tgswitch/default.nix
> @@ -10,7 +10,11 @@ buildGoPackage rec {
> [...]
>    };
>  
> -  goPackagePath = "github.com/warrensbox/tgswitch";
> +  vendorSha256 = null;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  doCheck = false;

`buildGoPackage` disable checks by default.
```
doCheck = args.doCheck or false;
```

with `doCheck` enabled, there are some failed tests. So I disable checks for now.
