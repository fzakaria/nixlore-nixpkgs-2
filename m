From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 18:35:57 +0000
Message-ID: <231065.rc1369100196@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369100196
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,204 @@
> [...]
> +    tar -C $out --no-same-owner -xvf backup.tar
> +  '');
> +
> +  # merge the user configs into the default configs
> +  config_tar = pkgs.runCommand "fastnetmon-config.tar" {
> +    nativeBuildInputs = with pkgs; [ jq ];
> +  } ''
> +    jq -s add ${default_configs}/main.json ${pkgs.writeText (baseNameOf "main-add.json") (builtins.toJSON cfg.settings)} > main.json

Why are you using baseNameOf here? 
doing `builtins.baseNameOf "main-add.json"` in a nix repl just returns the same value
