From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Sat, 12 Mar 2022 16:27:01 +0000
Message-ID: <163862.rc825321859@nixpkgs.nixlore.dev>
In-Reply-To: <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r825321859
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,224 @@
> [...]
> +        description = ''
> +          Set version of pounce package to use.
> +        '';
> +      };
> +
> +      hostAddress = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";

listening on IPv4 only by default is slowly becoming a bit anachronistic. maybe `localhost` instead, or does pounce on all addresses automatically when not told where to listen? (in that case `nullOr str` with `null` default would be fitting)
