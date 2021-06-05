From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: fix cross by disabling documentation
Date: Sat, 05 Jun 2021 15:37:52 +0000
Message-ID: <125772.rc646004428@nixpkgs.nixlore.dev>
In-Reply-To: <125772.patch.ec23cb499176@nixpkgs.nixlore.dev>
References: <125772@nixpkgs.nixlore.dev> <125772.patch.ec23cb499176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125772#discussion_r646004428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -36,16 +38,20 @@ common =
>  
>        VERSION_SUFFIX = suffix;
>  
> -      outputs = [ "out" "dev" "man" "doc" ];
> +      outputs =
> +        [ "out" "dev" ]
> +        ++ lib.optionals enableDocumentation [ "man" "doc" ];

```suggestion
      outputs = [ "out" "dev" ]
        ++ lib.optionals enableDocumentation [ "man" "doc" ];
```
