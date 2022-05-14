From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: init at unstable-2022-02-24
Date: Sat, 14 May 2022 21:14:08 +0000
Message-ID: <173050.rc873075346@nixpkgs.nixlore.dev>
In-Reply-To: <173050.rc873074923@nixpkgs.nixlore.dev>
References: <173050@nixpkgs.nixlore.dev> <173050.rc873074923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173050#discussion_r873075346
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/share/themes
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    bash scripts/install.sh -d $out/share/themes -t ${color} \

Sure it would be, but the install fails because of a missing asset. https://github.com/catppuccin/gtk/issues/17
