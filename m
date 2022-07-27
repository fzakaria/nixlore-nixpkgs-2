From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Wed, 27 Jul 2022 12:49:48 +0000
Message-ID: <183093.rc931021305@nixpkgs.nixlore.dev>
In-Reply-To: <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r931021305
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -2,33 +2,49 @@
> [...]
> -    installShellCompletion --cmd cmctl \
> -      --bash <($out/bin/cmctl completion bash) \
> -      --fish <($out/bin/cmctl completion fish) \
> -      --zsh <($out/bin/cmctl completion zsh)
> +    $out/bin/cmctl completion bash > cmctl.bash
> +    $out/bin/cmctl completion zsh  > cmctl.zsh
> +    $out/bin/cmctl completion fish > cmctl.fish
> +    installShellCompletion cmctl.{bash,zsh,fish}

```suggestion
    installShellCompletion --cmd cmctl \
      --bash <($out/bin/cmctl completion bash) \
      --fish <($out/bin/cmctl completion fish) \
      --zsh <($out/bin/cmctl completion zsh)
```
