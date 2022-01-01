From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sat, 01 Jan 2022 07:14:08 +0000
Message-ID: <153038.rc777088793@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r777088793
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -8,7 +8,18 @@ let
> [...]
>    );
> -in {
> +  pluginManifest = {
> +    dependencies = builtins.listToAttrs (builtins.map (pkg: { name = getName pkg; value = getVersion pkg; }) cfg.plugins);
> +  };
> +  plugins = pkgs.runCommandLocal "thelounge-plugins" { } ''
> +    mkdir -p $out/node_modules
> +    echo '${builtins.toJSON pluginManifest}' >> $out/package.json

This should use `escapeShellArg`, will fix.
