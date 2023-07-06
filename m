From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Thu, 06 Jul 2023 09:25:42 +0000
Message-ID: <241528.rc1254177185@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1254177185
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,109 @@
> [...]
> +          if [[ -f $direnv_config_dir_home/direnvrc ]]; then
> +            source "$direnv_config_dir_home/direnvrc" >&2
> +          elif [[ -f $HOME/.direnvrc ]]; then
> +            source "$HOME/.direnvrc" >&2
> +          fi
> +
> +          unset direnv_config_dir_home
> +            ${cfg.direnvrcExtra}

Running extra config here should probably be done before loading user config
