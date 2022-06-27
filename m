From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cilium-cli: enable shell completion
Date: Mon, 27 Jun 2022 03:44:36 +0000
Message-ID: <179130.rc906946674@nixpkgs.nixlore.dev>
In-Reply-To: <179130.rc906910280@nixpkgs.nixlore.dev>
References: <179130@nixpkgs.nixlore.dev> <179130.rc906910280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179130#discussion_r906946674
X-GitHub-Login: bryanasdev000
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

Done @marsam.
