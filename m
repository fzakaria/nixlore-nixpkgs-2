From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:34:21 +0000
Message-ID: <245250.rc1272824680@nixpkgs.nixlore.dev>
In-Reply-To: <245250@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272824680
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +          --size=auto \
> +          --seed="${cfg.seed}" \
> +          --definitions="$amendedRepartDefinitions" \
> +          --split="${lib.boolToString cfg.split}" \
> +          image.raw
> +      '';
> +
> +    meta.maintainers = with lib.maintainers; [ nikstur ];

nit: I'm torn on the fact you made a building image chapter, I feel like this module should have its own documentation locally with `doc = ./building-images-with-systemd-repart.md` and we can have a global documentation referencing our options for that.
