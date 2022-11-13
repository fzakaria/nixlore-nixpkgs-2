From: "robintown" <robintown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-discord: init at unstable-2022-11-04
Date: Sun, 13 Nov 2022 05:18:16 +0000
Message-ID: <200462.rc1020843028@nixpkgs.nixlore.dev>
In-Reply-To: <200462.rc1019700204@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev> <200462.rc1019700204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462#discussion_r1020843028
X-GitHub-Login: robintown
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

The only thing that I could tell was missing compared to similar modules was `ProtectHome`. Is there anything else I should add?
