From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Thu, 03 Nov 2022 12:45:24 +0000
Message-ID: <198991.rc1012850437@nixpkgs.nixlore.dev>
In-Reply-To: <198991.rc1012850007@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev> <198991.rc1012850007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#discussion_r1012850437
X-GitHub-Login: AkihiroSuda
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

I suggest not to drop it, for consistency with the upstream
