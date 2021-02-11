From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Thu, 11 Feb 2021 15:59:42 +0000
Message-ID: <112755.rc574619552@nixpkgs.nixlore.dev>
In-Reply-To: <112755.patch.3270eec8f0e2@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.patch.3270eec8f0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r574619552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,43 @@ buildGoModule rec {
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  buildPhase = ''
> -    make bin/tkn
> +  preBuild = ''
> +    # Breaks build/check as go files are still included
> +    rm -rf ./third_party/VENDOR-LICENSE

```suggestion
    rm -r ./third_party/VENDOR-LICENSE
```
