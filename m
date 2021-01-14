From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Thu, 14 Jan 2021 20:25:30 +0000
Message-ID: <108947.rc557677366@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc556857075@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc556857075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r557677366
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

@bouk Sorry if I was unclear, but this was just for the bash files that will be translated at runtime to fish via fish-foreign-env. This way, the only thing that changes is if people decide to use babelfish, which will then (of course) change the topography of that directory.

Basically, just ensuring backwards compatibility.
