From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Tue, 28 Feb 2023 10:24:26 +0000
Message-ID: <214563.rc1119854123@nixpkgs.nixlore.dev>
In-Reply-To: <214563.rc1119814015@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.rc1119814015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1119854123
X-GitHub-Login: JulienMalka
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

Well flaresolverr is only a Python project, so its intrinsic platform support is ``platforms.all``. I am not sure it is helpful for users though because they will expect that if their platform is marked as supported then they can run the software, no?
