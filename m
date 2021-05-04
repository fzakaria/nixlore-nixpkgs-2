From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 04 May 2021 17:14:17 +0000
Message-ID: <109561.rc625961022@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc625887938@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc625887938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625961022
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,181 @@
> [...]
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStartPre =
> +          if (cfg.environmentFile != null) then ''
> +            ${pkgs.envsubst}/bin/envsubst \
> +              -i ${configurationYaml} \
> +              -o /run/matrix-dendrite/dendrite.yaml
> +          '' else ''
> +            ${pkgs.coreutils}/bin/cp ${configurationYaml} /run/matrix-dendrite/dendrite.yaml

I copied the behavior of the branch with `${pkgs.envsubst}/bin/envsubst` which introduces a "secret" into the file. I think it's better the behavior of both branches match
