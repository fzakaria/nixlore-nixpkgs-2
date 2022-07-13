From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Wed, 13 Jul 2022 13:31:48 +0000
Message-ID: <181347.rc920082620@nixpkgs.nixlore.dev>
In-Reply-To: <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r920082620
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -148,8 +252,16 @@ in
> [...]
>              # Hardcoded path AESM_CONFIG_FILE in psw/ae/aesm_service/source/utils/aesm_config.cpp
> -            "${configFile}:/etc/aesmd.conf"
> -          ];
> +            "${aesmdConfigFile}:/etc/aesmd.conf"
> +          ]
> +          ++ optional (!isNull cfg.qcnl.settings) (let
> +            toSnakeCase = replaceStrings upperChars (map (s: "_${s}") lowerChars);
> +            qcnlConfig = builtins.toJSON (mapAttrs' (name: value: nameValuePair (toSnakeCase name) value) (filterAttrs (n: v: !isNull v) cfg.qcnl.settings));

I probably would have gone for an explicit mapping here but I agree that it is easier to add new options with your approach. On the other hand, it might be more fragile.
