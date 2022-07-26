From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Tue, 26 Jul 2022 23:20:48 +0000
Message-ID: <182382.rc930489114@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.decaf3e0efe2@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.decaf3e0efe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930489114
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
> @@ -11,15 +11,25 @@ let
> [...]
>    configFile = settingsFormat.generate "config.yaml" filteredSettings;
>  
> -  startPreScript = pkgs.writeShellScript "dex-start-pre" (''
> -  '' + (concatStringsSep "\n" (builtins.map (file: ''
> -    ${pkgs.replace-secret}/bin/replace-secret '${file}' '${file}' /run/dex/config.yaml
> -  '') secretFiles)));
> +  startPreScript = pkgs.writeShellScript "dex-start-pre"
> +  (concatStringsSep "\n" (builtins.map (file: ''

This should be indented.
