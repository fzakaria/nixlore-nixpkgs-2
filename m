From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Fri, 03 Mar 2023 21:21:12 +0000
Message-ID: <214563.rc1125021875@nixpkgs.nixlore.dev>
In-Reply-To: <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1125021875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Proxy server to bypass Cloudflare protection";
> +    homepage = "https://github.com/FlareSolverr/FlareSolverr";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ julienmalka ];
> +    # Flaresolverr will not run without chromedriver and xvfb-run
> +    platforms = lib.intersectLists chromedriver.meta.platforms xvfb-run.meta.platforms;

Making this directory depending on chromiumdriver is fine but xvfg-run is silly because that is a shell script https://github.com/archlinux/svntogit-packages/blob/packages/xorg-server/repos/extra-x86_64/xvfb-run

```suggestion
    # Flaresolverr will not run without chromedriver
    inherit (chromedriver.meta) platforms;
```
