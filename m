From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 20:41:35 +0000
Message-ID: <257733.rc1438710020@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1438679707@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1438679707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1438710020
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,208 @@
> [...]
> +            type = types.str;
> +            description = mdDoc ''
> +              The username value that you have to provide when authenticating.
> +            '';
> +          };
> +
> +          passwordFile = mkOption {
> +            type = types.path;

I don't think putting a default is a good option here so I change the type to `nullOr path`.
