From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Wed, 13 Jan 2021 21:54:33 +0000
Message-ID: <108947.rc556873484@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc556857075@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc556857075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r556873484
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -105,72 +135,152 @@ in
> [...]
> +        etc."fish/interactiveShellInit.fish".source = babelfishTranslate envInteractiveShellInit;
> +     })
> +
> +      (mkIf (!cfg.useBabelfish)
> +      {
> +        etc."fish/shellInit".text = cfge.shellInit;
> +        etc."fish/loginShellInit".text = cfge.loginShellInit;
> +        etc."fish/interactiveShellInit".text = cfge.interactiveShellInit;

Additionally, should these become `.source = envShellInit` and the like, since we have those defined up above? Do you know if that would work?
