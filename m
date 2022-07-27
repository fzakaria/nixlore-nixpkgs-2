From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Wed, 27 Jul 2022 12:48:44 +0000
Message-ID: <183093.rc931020103@nixpkgs.nixlore.dev>
In-Reply-To: <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r931020103
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -2,33 +2,49 @@
> [...]
>    subPackages = [ "cmd/ctl" ];
>  
> -  ldflags = [ "-s" "-w" ];
> +  ldflags = [
> +    "-s" "-w"
> +    # See https://github.com/cert-manager/cert-manager/blob/4486c01f726f17d2790a8a563ae6bc6e98465505/make/cmctl.mk#L1
> +    "-X" "github.com/cert-manager/cert-manager/cmd/ctl/pkg/build.name=cmctl"
> +    "-X" "github.com/cert-manager/cert-manager/cmd/ctl/pkg/build/commands.registerCompletion=true"

```suggestion
    "-X github.com/cert-manager/cert-manager/cmd/ctl/pkg/build.name=cmctl"
    "-X github.com/cert-manager/cert-manager/cmd/ctl/pkg/build/commands.registerCompletion=true"
```
