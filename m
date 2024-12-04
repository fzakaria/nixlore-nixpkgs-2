From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Wed, 04 Dec 2024 09:20:08 +0000
Message-ID: <198728.rc1869040571@nixpkgs.nixlore.dev>
In-Reply-To: <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1869040571
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
> @@ -47,6 +47,28 @@ in
>          '';
>        };
>  
> +      copyDefault = mkOption {
> +        default = versionOlder config.system.stateVersion "24.05";
> +        defaultText = literalExpression ''
> +          versionOlder config.system.stateVersion "24.05"
> +        '';

This should be 25.05. Looks good otherwise
