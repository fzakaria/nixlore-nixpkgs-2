From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 15:41:33 +0000
Message-ID: <182756.rc929032284@nixpkgs.nixlore.dev>
In-Reply-To: <182756.rc928995982@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.rc928995982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r929032284
X-GitHub-Login: jian-lin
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

yeah, that's a bit confusing.

What do you think about:
1. using better names, e.g. `extraConfig` -> `defcfgConfig`
2. leaving it unchanged because `extraConfig` also makes sense semantically
3. deleting both `device` and `extraConfig` and letting users write the whole config file in `config`
