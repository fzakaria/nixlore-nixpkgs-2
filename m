From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: allow arbitrary yaml functions
Date: Tue, 02 Jun 2020 13:44:07 +0000
Message-ID: <89337.rc433885662@nixpkgs.nixlore.dev>
In-Reply-To: <89337.patch.da6b277f9698@nixpkgs.nixlore.dev>
References: <89337@nixpkgs.nixlore.dev> <89337.patch.da6b277f9698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89337#discussion_r433885662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -11,9 +11,9 @@ let
> [...]
>    configFile = pkgs.runCommand "configuration.yaml" { preferLocalBuild = true; } ''
>      ${pkgs.remarshal}/bin/json2yaml -i ${configJSON} -o $out
> -    # Hack to support secrets, that are encoded as custom yaml objects,
> -    # https://www.home-assistant.io/docs/configuration/secrets/
> -    sed -i -e "s/'\!secret \(.*\)'/\!secret \1/" $out
> +    # Hack to support custom yaml objects,
> +    # i.e. secrets: https://www.home-assistant.io/docs/configuration/secrets/
> +    sed -i -e "s/'\!\([a-z_]\+\) \(.*\)'/\!\1 \2/;s/^\!\!/\!/;" $out

Looks good. Could just include your include example to the `config` option description? Than people know that they can use `!` in strings.
