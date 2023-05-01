From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Mon, 01 May 2023 21:46:55 +0000
Message-ID: <227588.rc1181917911@nixpkgs.nixlore.dev>
In-Reply-To: <227588.patch.1f438f858fea@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev> <227588.patch.1f438f858fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#discussion_r1181917911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -345,58 +457,81 @@ in
> [...]
> +              for file in *.html **/*.html ; do
> +                ${pkgs.sd}/bin/sd '' '{{ include "$1" }}' $file
> +              done
> +              rm config.js
> +              rm interface_config.js
> +              cp -R . $out
> +              cp ${overrideJs "${pkgs.jitsi-meet}/config.js" "config" (recursiveUpdate defaultCfg cfg.config) cfg.extraConfig} $out/config.js
> +              cp ${overrideJs "${pkgs.jitsi-meet}/interface_config.js" "interfaceConfig" cfg.interfaceConfig ""} $out/interface_config.js

Always rebuilding the package for the module is not ideal. Also this should probably use a mkPackageOption.
