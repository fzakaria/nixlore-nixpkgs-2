From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 15:07:52 +0000
Message-ID: <182756.rc928995982@nixpkgs.nixlore.dev>
In-Reply-To: <182756.patch.b6617bb59438@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.patch.b6617bb59438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r928995982
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -0,0 +1,156 @@
> [...]
> +  mkName = name: "kanata-${name}";
> +
> +  mkConfig = name: keyboard: pkgs.writeText "${mkName name}-config.kdb" ''
> +    (defcfg
> +      ${keyboard.extraConfig}
> +      linux-dev ${keyboard.device})
> +
> +    ${keyboard.config}

second-guessing myself on `extraConfig` now. `config` and `extraConfig` sounds like they belong together when they apparently don't. maybe `definition` would be better than `config`? (honest question! not familiar with the terms of this tool).
