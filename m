From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] refactor hyprwm
Date: Mon, 17 Oct 2022 02:31:05 +0000
Message-ID: <196339.rc996564235@nixpkgs.nixlore.dev>
In-Reply-To: <196339.patch.5cbb3a13776d@nixpkgs.nixlore.dev>
References: <196339@nixpkgs.nixlore.dev> <196339.patch.5cbb3a13776d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196339#discussion_r996564235
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 ../hyprctl/hyprctl ./Hyprland -t $out/bin
> +
> +    runHook postInstall
> +  '';

We might want to switch this to be more inline with how upstream builds hyprland: https://github.com/hyprwm/Hyprland/blob/main/nix/default.nix, as this will probably make version bumps simpler.
