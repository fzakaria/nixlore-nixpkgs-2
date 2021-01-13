From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Wed, 13 Jan 2021 21:39:41 +0000
Message-ID: <108947.rc556857075@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r556857075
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

These used to be under `fish/foreign-env` -- if somebody (for whatever reason) was relying on these files, they will be newly-broken. Should probably just change the `sourceEnv` function to take not a path but a name so you can prepend `/etc/fish/foreign-env` to it when we're not using babelfish (e.g. `sourceEnv "shellInit"`, which would use fenv to source `/etc/fish/foreign-env/shellInit`, and `/etc/fish/shellInit.fish` with babelfish.
