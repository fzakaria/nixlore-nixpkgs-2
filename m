From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-serve: fix NIX_SECRET_KEY_FILE
Date: Thu, 02 Dec 2021 11:58:52 +0000
Message-ID: <148201.rc761024681@nixpkgs.nixlore.dev>
In-Reply-To: <148201.rc760902741@nixpkgs.nixlore.dev>
References: <148201@nixpkgs.nixlore.dev> <148201.rc760902741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148201#discussion_r761024681
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -61,16 +59,19 @@ in
> [...]
>          Restart = "always";
>          RestartSec = "5s";
> -        ExecStart = "${pkgs.nix-serve}/bin/nix-serve " +
> -          "--listen ${cfg.bindAddress}:${toString cfg.port} ${cfg.extraParams}";
>          User = "nix-serve";
>          Group = "nix-serve";
>          DynamicUser = true;
> +        LoadCredential = "NIX_SECRET_KEY_FILE:${cfg.secretKeyFile}";

thanks
