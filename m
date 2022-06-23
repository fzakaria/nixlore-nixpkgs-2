From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add keymap support
Date: Thu, 23 Jun 2022 06:08:11 +0000
Message-ID: <168600.rc904614444@nixpkgs.nixlore.dev>
In-Reply-To: <168600.patch.6d6c1c341c87@nixpkgs.nixlore.dev>
References: <168600@nixpkgs.nixlore.dev> <168600.patch.6d6c1c341c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168600#discussion_r904614444
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -136,22 +136,33 @@ in
> [...]
>            ${optionalString cfg.earlySetup ''
>              setfont -C /dev/console $extraUtils/share/consolefonts/font.psf
>            ''}
> -        '';
> +        '');
> +
> +        boot.initrd.systemd.contents = {
> +          "/etc/kbd".source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share";

Do you mind explaining me what exactly are you doing here?
What is `config.boot.initrd.systemd.package.kbd` and how is it different from `pkgs.kbd`?

Also, below, couldn't you just add `consoleEnv` to the `storePaths`?
