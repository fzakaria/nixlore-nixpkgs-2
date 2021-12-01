From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-serve: fix NIX_SECRET_KEY_FILE
Date: Wed, 01 Dec 2021 21:46:54 +0000
Message-ID: <148201.rc760595298@nixpkgs.nixlore.dev>
In-Reply-To: <148201.patch.2fb77151e8fb@nixpkgs.nixlore.dev>
References: <148201@nixpkgs.nixlore.dev> <148201.patch.2fb77151e8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148201#discussion_r760595298
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -61,16 +61,19 @@ in
>  
>        path = [ config.nix.package.out pkgs.bzip2.bin ];
>        environment.NIX_REMOTE = "daemon";
> -      environment.NIX_SECRET_KEY_FILE = cfg.secretKeyFile;
> +
> +      script = ''
> +        export NIX_SECRET_KEY_FILE="$CREDENTIALS_DIRECTORY/NIX_SECRET_KEY_FILE"
> +        ${pkgs.nix-serve}/bin/nix-serve --listen ${cfg.bindAddress}:${toString cfg.port} ${cfg.extraParams}

Should probably prepend ``exec`` here.
