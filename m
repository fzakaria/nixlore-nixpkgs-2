From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 15:59:35 +0000
Message-ID: <182756.rc929050326@nixpkgs.nixlore.dev>
In-Reply-To: <182756.rc928995982@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.rc928995982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r929050326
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

another option would be `extraDefcfg`. that or your third suggestion sound like the best options
