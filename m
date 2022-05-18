From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:26:02 +0000
Message-ID: <162484.rc875967569@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875967569
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +                      Keep in mind root is overwritten by keterRoot.
> +                      which is required for the nix derivation.
> +                      '';
> +    };
> +
> +    bundle = {
> +        executable = lib.mkOption {
> +            type = lib.types.str;

Make this a path? And change the default to `${lib.getBin pkgs.bash}/bin/bash` and add some 
`defaultText = literalExpression "${pkgs.bash}/bin/bash"`
