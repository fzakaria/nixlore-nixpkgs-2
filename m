From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij: 0.5.1 -> 0.6.0
Date: Fri, 30 Apr 2021 07:47:35 +0000
Message-ID: <121201.rc623683136@nixpkgs.nixlore.dev>
In-Reply-To: <121201.rc623495189@nixpkgs.nixlore.dev>
References: <121201@nixpkgs.nixlore.dev> <121201.rc623495189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121201#discussion_r623683136
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -22,13 +22,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    postInstall = ''
> -    installShellCompletion assets/completions/zellij.{bash,fish} --zsh assets/completions/_zellij
> +    mkdir -p assets/completions
> +    for shell in fish bash zsh; do
> +      $out/bin/zellij generate-completion $shell > assets/completions/zellij.$shell
> +    done
> +    installShellCompletion assets/completions/zellij.{bash,fish} --zsh assets/completions/zellij.zsh

I think this one needs a little tweak, since the assets/completions/zellij.zsh needs to be created. But the idea of trying to do it in a single command is good I think.
