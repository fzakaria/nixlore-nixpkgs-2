From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij: 0.5.1 -> 0.6.0
Date: Thu, 29 Apr 2021 23:43:37 +0000
Message-ID: <121201.rc623495189@nixpkgs.nixlore.dev>
In-Reply-To: <121201.patch.29432ca696f3@nixpkgs.nixlore.dev>
References: <121201@nixpkgs.nixlore.dev> <121201.patch.29432ca696f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121201#discussion_r623495189
X-GitHub-Login: SuperSandro2000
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

```suggestion
    installShellCompletion --cmd \
      --bash <($out/bin/zellij generate-completion bash) \
      --fish <($out/bin/zellij generate-completion fish) \
      --zsh assets/completions/zellij.zsh
```
