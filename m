From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-discord: init at unstable-2022-11-04
Date: Wed, 16 Nov 2022 00:21:16 +0000
Message-ID: <200462.rc1023382558@nixpkgs.nixlore.dev>
In-Reply-To: <200462.rc1019700204@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev> <200462.rc1019700204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462#discussion_r1023382558
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,130 @@
> [...]
> +        old_umask=$(umask)
> +        umask 0177
> +        # Extract the AS and HS tokens from the registration and add them to the settings file
> +        ${pkgs.yq}/bin/yq -y ".appservice.as_token = $(${pkgs.yq}/bin/yq .as_token ${registrationFile}) | .appservice.hs_token = $(${pkgs.yq}/bin/yq .hs_token ${registrationFile})" ${settingsFile} > ${runtimeSettingsFile}
> +        umask $old_umask
> +      '';
> +
> +      serviceConfig = {

You can try running `systemd-analyze security <service-name>` and fixing up some obvious stuff. Here's an [example](https://github.com/NixOS/nixpkgs/blob/733dcaf53df671a4f58a6d1fb76cc6c476568bf2/nixos/modules/services/security/endlessh-go.nix#L98-L129). It doesn't have to be this excessive, though.
