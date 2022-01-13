From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Thu, 13 Jan 2022 22:01:17 +0000
Message-ID: <114419.rc784356939@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc780805544@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc780805544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r784356939
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/as-formats.nix b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
> @@ -0,0 +1,160 @@
> [...]
> +    '';
> +  };
> +
> +  matrix-appservice = {
> +    startupScript = ''
> +      ${command} \
> +        --config=$SETTINGS_FILE \
> +        --port=$(echo ${asConfig.listenAddress} | sed 's/.*://') \

ohh my bad, its not used, I was debating between using `listenAddress` or `host`/`port` options and decided on using the latter so I could set a default host. I actually think I'm just going to remove the `matrix-appservice` format, since a user would have to override most of it anyways. And I'm not currently using any `matrix-appservice` bridges, so I can't test it.
