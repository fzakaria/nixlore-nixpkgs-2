From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 17:28:15 +0000
Message-ID: <93450.rc456933882@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc456926337@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc456926337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456933882
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -256,31 +326,33 @@ in {
> [...]
>          createHome = true;
> -        description = "Mediatomb DLNA Server User";
> +        description = "${name} DLNA Server User";
>        };
>      };
>  
> -    networking.firewall = {
> +    networking.firewall.interfaces."${cfg.interface}" = {

Also I read we should not deal with the firewall rules within the service.
I kept this though as it's already the existing behavior...
(And the PR is getting a "tad" big already... ;)
