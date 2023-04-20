From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: build from source
Date: Thu, 20 Apr 2023 22:41:06 +0000
Message-ID: <226974.rc1173151583@nixpkgs.nixlore.dev>
In-Reply-To: <226974.patch.e6a04bc9eff5@nixpkgs.nixlore.dev>
References: <226974@nixpkgs.nixlore.dev> <226974.patch.e6a04bc9eff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226974#discussion_r1173151583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -59,15 +76,25 @@ buildGoModule rec {
> [...]
> +    cp -R ./{templates,options} ${frontend}/public $data
>      mkdir -p $out
>      cp -R ./options/locale $out/locale
>      wrapProgram $out/bin/gitea \
>        --prefix PATH : ${lib.makeBinPath [ bash git gzip openssh ]}
>    '';
>  
> +  ## $data is not available in go-modules.drv and preBuild isn't needed

```suggestion
  # $data is not available in go-modules.drv and preBuild isn't needed
```

even if it isn't required, if it does nothing undesirable we should just leave it as is.
