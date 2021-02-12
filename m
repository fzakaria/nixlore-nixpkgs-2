From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Fri, 12 Feb 2021 17:43:56 +0000
Message-ID: <112755.rc575394569@nixpkgs.nixlore.dev>
In-Reply-To: <112755.patch.3270eec8f0e2@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.patch.3270eec8f0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r575394569
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,42 @@ buildGoModule rec {
> [...]
> +  postInstall = ''
> +    installManPage docs/man/man1/*
> 
>      installShellCompletion --cmd tkn \
>        --bash <($out/bin/tkn completion bash) \
>        --fish <($out/bin/tkn completion fish) \
> -      --zsh <($out/bin/tkn completion zsh)
> +      --zsh  <($out/bin/tkn completion zsh)

Please revert this change which adds an extra unnecessary space.
