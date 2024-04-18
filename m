From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Thu, 18 Apr 2024 21:40:33 +0000
Message-ID: <236655.rc1571421094@nixpkgs.nixlore.dev>
In-Reply-To: <236655.patch.656d6da1ac73@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev> <236655.patch.656d6da1ac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#discussion_r1571421094
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -40,10 +46,66 @@ symlinkJoin {
> [...]
> +    ''"''${args[@]}"''
> +
> +    # Data storage.
> +    ''--bind "''${XDG_DATA_HOME:-$HOME/.local/share}/PrismLauncher" $HOME/.local/share/PrismLauncher''
> +    "--unsetenv XDG_DATA_HOME"
> +
> +    # Block dangerous D-Bus.
> +    "--unsetenv DBUS_SESSION_BUS_ADDRESS"

```suggestion
    "--unsetenv DBUS_SESSION_BUS_ADDRESS"
    
    # Allows fontconfig customization and discover fonts installed through home-manager
    ''--ro-bind-try "''${XDG_CONFIG_HOME:-$HOME/.config}/fontconfig" $HOME/.config/fontconfig''
```
