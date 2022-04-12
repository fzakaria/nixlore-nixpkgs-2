From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: add `extraArgs` and properly escape systemd exec args
Date: Tue, 12 Apr 2022 08:09:05 +0000
Message-ID: <168292.rc848116787@nixpkgs.nixlore.dev>
In-Reply-To: <168292.rc847847706@nixpkgs.nixlore.dev>
References: <168292@nixpkgs.nixlore.dev> <168292.rc847847706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168292#discussion_r848116787
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -6,46 +6,46 @@ let
> [...]
> -  escape    = builtins.replaceStrings ["%"] ["%%"];
> -  ifNotNull = v: s: optionalString (v != null) s;
> +  escape = builtins.replaceStrings [ "%" ] [ "%%" ];
>  
> -  startupCommand = lib.concatStringsSep " "
> -    [ # Basic startup
> -      "${crdb}/bin/cockroach start"
> +  startupCommand = lib.escapeShellArgs

Thanks :) But the existing module has some existing ad-hoc escaping for systemd's `%` syntax. I'll need to remove that too.
