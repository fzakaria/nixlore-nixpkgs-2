From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reduce pam files rebuilds on updates
Date: Sat, 07 Aug 2021 12:24:17 +0000
Message-ID: <133014.rc684626829@nixpkgs.nixlore.dev>
In-Reply-To: <133014.patch.1645acf1d3e9@nixpkgs.nixlore.dev>
References: <133014@nixpkgs.nixlore.dev> <133014.patch.1645acf1d3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133014#discussion_r684626829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -65,42 +65,40 @@ in
> [...]
> -
> -              (mapAttrs (n: toList) cfg.sessionVariables)
> -              suffixedVariables
> -            ]));
> -      in
> -        pkgs.writeText "pam-environment" "${pamVariables}\n";
> -
> +    environment.etc."pam-environment".text = let

We probably also could link this in the system profile somehow instead of /etc?
