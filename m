From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Sat, 04 Mar 2023 10:19:26 +0000
Message-ID: <214563.rc1125433942@nixpkgs.nixlore.dev>
In-Reply-To: <214563.rc1125021875@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.rc1125021875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1125433942
X-GitHub-Login: RaitoBezarius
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

Though, it highly depends on Xorg, which I think chromedriver.meta.platforms does not reflect.
