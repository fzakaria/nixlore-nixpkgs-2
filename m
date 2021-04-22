From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcs: init at unstable-2021-04-07
Date: Thu, 22 Apr 2021 19:59:42 +0000
Message-ID: <120007.rc618699988@nixpkgs.nixlore.dev>
In-Reply-To: <120007.patch.981f2ec938db@nixpkgs.nixlore.dev>
References: <120007@nixpkgs.nixlore.dev> <120007.patch.981f2ec938db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120007#discussion_r618699988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dcs/default.nix b/pkgs/tools/text/dcs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [
> +    python3Packages.slimit
> +    (perl.withPackages (p: [ p.CSSMinifier ]))
> +    zopfli
> +  ];
> +
> +  postBuild = ''
> +    make -C static

```suggestion
    make -C static -j$NIX_BUILD_CORES
```
