From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Sun, 01 Aug 2021 09:31:19 +0000
Message-ID: <132058.rc680482075@nixpkgs.nixlore.dev>
In-Reply-To: <132058.rc680473149@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev> <132058.rc680473149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058#discussion_r680482075
X-GitHub-Login: symphorien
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

Another possible approach (which depends on squid error messages) is to only fail the test if `squid -k` prints the tested filename on stdout. This way it means that it complains on something that was wrong with the configuration file itself instead of something missing in the sandbox.
