From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Thu, 26 Aug 2021 13:06:33 +0000
Message-ID: <132058.rc696610206@nixpkgs.nixlore.dev>
In-Reply-To: <132058.rc680473149@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev> <132058.rc680473149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058#discussion_r696610206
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

> Another possible approach (which depends on squid error messages) is to only fail the test if squid -k prints the tested filename on stdout.

It could be done. However, I'd prefer to do that kind of (possibly complicated) string matching locally and let the upstream module remain simple and allow me to pass in the validated file directly.
