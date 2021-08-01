From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Sun, 01 Aug 2021 09:00:45 +0000
Message-ID: <132058.rc680478276@nixpkgs.nixlore.dev>
In-Reply-To: <132058.rc680473149@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev> <132058.rc680473149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058#discussion_r680478276
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
> @@ -95,6 +95,10 @@ let
>      refresh_pattern .               0       20%     4320
>    '');
>  
> +  squidConfig = pkgs.runCommand "squid-validated.conf" {} ''
> +    ${pkgs.squid}/bin/squid -k parse -f "${squidConfigRaw}"

I see the problem. (annoying that "parse" actually means more than parsing) :)

In that case, I think I'll prefer my alternate suggestion, i.e. expose an option for "configFile", which defaults to writeText of configText.

This would at least make it easier for me to generate (and optionally verify) the config file myself.
