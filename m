From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 15:28:29 +0000
Message-ID: <95880.rc474770494@nixpkgs.nixlore.dev>
In-Reply-To: <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev> <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#discussion_r474770494
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -212,10 +211,20 @@ in
> [...]
> -        type = types.lines;
> -        default = "";
> -        description = "Additional text to be appended to <filename>postgresql.conf</filename>.";
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool int str ]);
> +        default = {};
> +        description = ''
> +        '';

Description missing :)
