From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Thu, 14 Jan 2021 09:48:21 +0000
Message-ID: <108947.rc557267662@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc556857075@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc556857075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r557267662
X-GitHub-Login: bouk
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

I don't think we need to keep these under foreign-env, especially since we have the flag now. Also because those files were in bash format not fish, so it doesn't make sense to replace them with fish files
