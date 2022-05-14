From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: init at unstable-2022-02-24
Date: Sat, 14 May 2022 21:14:27 +0000
Message-ID: <173050.rc873075357@nixpkgs.nixlore.dev>
In-Reply-To: <173050.rc873074991@nixpkgs.nixlore.dev>
References: <173050@nixpkgs.nixlore.dev> <173050.rc873074991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173050#discussion_r873075357
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    substituteInPlace 'scripts/install.sh' \
> +      --replace '$(git rev-parse --show-toplevel)' "$PWD"
> +
> +    runHook postPatch
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/share/themes

Right, forgot to move it after addingthe `installPhase`.
