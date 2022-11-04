From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Fri, 04 Nov 2022 11:59:52 +0000
Message-ID: <198991.rc1013941701@nixpkgs.nixlore.dev>
In-Reply-To: <198991.rc1012850007@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev> <198991.rc1012850007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#discussion_r1013941701
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -29,16 +37,35 @@ buildGoModule rec {
> [...]
> +        --prefix CNI_PATH : "${cni-plugins}/bin"
> 
> -    installShellCompletion --cmd nerdctl \
> -      --bash <($out/bin/nerdctl completion bash) \
> -      --fish <($out/bin/nerdctl completion fish) \
> -      --zsh <($out/bin/nerdctl completion zsh)
> -  '';
> +      install -D extras/rootless/containerd-rootless.sh $out/bin/containerd-rootless

could leave it but when a script is packaged in `xyz/bin` typically you drop the suffixes
If it was just local or hidden the prefix would stay
