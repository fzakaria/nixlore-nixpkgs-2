From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stunnel service: allow specifying listening ip
Date: Mon, 02 Nov 2020 09:40:08 +0000
Message-ID: <99003.rc515846673@nixpkgs.nixlore.dev>
In-Reply-To: <99003.rc515844043@nixpkgs.nixlore.dev>
References: <99003@nixpkgs.nixlore.dev> <99003.rc515844043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99003#discussion_r515846673
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -16,8 +16,12 @@ let
> [...]
> -        type = types.int;
> -        description = "On which port stunnel should listen for incoming TLS connections.";
> +        type = types.either types.str types.int;
> +        description = ''
> +	  On which [host:]port stunnel should listen for incoming TLS connections.
> +	  Note that unlike other softwares stunnel ipv6 address need no brackets,
> +	  so to listen on all IPv6 addresses on port 1234 one would use ':::1234'.
> +	'';

Are you sure? I see the indentation I used all over the place (`git grep -A 5 "description = ''"`)
I had disabled documentation building but will turn it back on to check, will repost in a few minutes
