From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 06:18:37 +0000
Message-ID: <109561.rc574270841@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574270841
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,208 @@
> [...]
> +      script = lib.concatStringsSep "\n" (
> +        lib.optionals (cfg.registrationSecretFile != null) [
> +          "eval export $(cat ${cfg.registrationSecretFile} | ${pkgs.jq}/bin/jq -aR . )"
> +        ] ++ [
> +          ''
> +            configFile=$(mktemp)
> +            ${pkgs.envsubst}/bin/envsubst -i ${configurationYaml} -o "$configFile"
> +            ${dendriteServerCmd}

Use `exec` so the shell is not part of the process tree.
