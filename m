From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubble: 0.9.0 -> 0.10.0
Date: Mon, 27 Jun 2022 01:43:29 +0000
Message-ID: <179127.rc906910909@nixpkgs.nixlore.dev>
In-Reply-To: <179127.patch.8341401554ac@nixpkgs.nixlore.dev>
References: <179127@nixpkgs.nixlore.dev> <179127.patch.8341401554ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179127#discussion_r906910909
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hubble/default.nix b/pkgs/applications/networking/cluster/hubble/default.nix
> @@ -13,11 +13,36 @@ buildGoModule rec {
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    $out/bin/hubble completion bash > hubble.bash
> +    $out/bin/hubble completion zsh > hubble.zsh
> +    $out/bin/hubble completion fish > hubble.fish
> +    installShellCompletion hubble.{bash,zsh,fish}

nitpick:
```suggestion
    installShellCompletion --cmd hubble \
      --bash <($out/bin/hubble completion bash) \
      --fish <($out/bin/hubble completion fish) \
      --zsh <($out/bin/hubble completion zsh)
```
