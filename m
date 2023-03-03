From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Fri, 03 Mar 2023 21:21:50 +0000
Message-ID: <214563.rc1125022509@nixpkgs.nixlore.dev>
In-Reply-To: <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1125022509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    --replace "NIX_STORE_DRIVER_PATH" "${chromedriver}/bin/chromedriver"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share
> +    cp -r src $out/share
> +    cp package.json $out/share

```suggestion
    cp -r src $out/share/flaresolverr
    cp package.json $out/share/flaresolverr
```
otherwise we might run into conflicts with other packages when installing system wide
