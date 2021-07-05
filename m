From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia: unbreak
Date: Mon, 05 Jul 2021 16:21:44 +0000
Message-ID: <128498.rc664038319@nixpkgs.nixlore.dev>
In-Reply-To: <128498.patch.59816778ad66@nixpkgs.nixlore.dev>
References: <128498@nixpkgs.nixlore.dev> <128498.patch.59816778ad66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128498#discussion_r664038319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -66,6 +64,17 @@ python3Packages.buildPythonApplication rec {
> [...]
> +        # tweak version requirements to what's available in Nixpkgs
> +    substituteInPlace setup.py \
> +    --replace "aiohttp==3.7.4" "aiohttp>=3.7.4" \
> +    --replace "sortedcontainers==2.3.0" "sortedcontainers>=2.3.0" \
> +    --replace "click==7.1.2" "click>=7.1.2" \
> +    --replace "clvm_rs==0.1.7" "clvm_rs>=0.1.7" \
> +    --replace "clvm==0.9.6" "clvm>=0.9.6" \
> +    #

```suggestion
    # tweak version requirements to what's available in Nixpkgs
    substituteInPlace setup.py \
      --replace "aiohttp==3.7.4" "aiohttp>=3.7.4" \
      --replace "sortedcontainers==2.3.0" "sortedcontainers>=2.3.0" \
      --replace "click==7.1.2" "click>=7.1.2" \
      --replace "clvm_rs==0.1.7" "clvm_rs>=0.1.7" \
      --replace "clvm==0.9.6" "clvm>=0.9.6" \
```
