From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 04 May 2021 17:15:42 +0000
Message-ID: <109561.rc625962053@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc625889153@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc625889153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625962053
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,181 @@
> [...]
> +        RuntimeDirectory = "matrix-dendrite";
> +        RuntimeDirectoryMode = "0700";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStartPre =
> +          if (cfg.environmentFile != null) then ''
> +            ${pkgs.envsubst}/bin/envsubst \
> +              -i ${configurationYaml} \
> +              -o /run/matrix-dendrite/dendrite.yaml

I think so, this can be done in the sandboxing PR
