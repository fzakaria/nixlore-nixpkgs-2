From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Tue, 28 Feb 2023 10:05:44 +0000
Message-ID: <214563.rc1119830410@nixpkgs.nixlore.dev>
In-Reply-To: <214563.rc1119814015@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.rc1119814015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1119830410
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Proxy server to bypass Cloudflare protection";
> +    homepage = "https://github.com/FlareSolverr/FlareSolverr";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ julienmalka ];
> +    platforms = [ "x86_64-linux" ];

Hm, IMHO, you should not encode dependency platforms in the final program.
You should encode the intrinsic platform support for this package, because otherwise, you will cripple it artificially.
If a dependency (chromedriver) is unsupported, it will break at this step rather than here.
You also enable a user to provide a stand-in replacement.
