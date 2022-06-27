From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cilium-cli: enable shell completion
Date: Mon, 27 Jun 2022 01:41:27 +0000
Message-ID: <179130.rc906910280@nixpkgs.nixlore.dev>
In-Reply-To: <179130.patch.7a242c5d029f@nixpkgs.nixlore.dev>
References: <179130@nixpkgs.nixlore.dev> <179130.patch.7a242c5d029f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179130#discussion_r906910280
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cilium/default.nix b/pkgs/applications/networking/cluster/cilium/default.nix
> @@ -30,6 +29,14 @@ buildGoModule rec {
> [...]
>    '';
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    $out/bin/cilium completion bash > cilium.bash
> +    $out/bin/cilium completion zsh > cilium.zsh
> +    $out/bin/cilium completion fish > cilium.fish
> +    installShellCompletion cilium.{bash,zsh,fish}

nitpick
```suggestion
    installShellCompletion --cmd cilium \
      --bash <($out/bin/cilium completion bash) \
      --fish <($out/bin/cilium completion fish) \
      --zsh <($out/bin/cilium completion zsh)
```
