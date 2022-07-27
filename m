From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Wed, 27 Jul 2022 12:54:43 +0000
Message-ID: <183093.rc931026326@nixpkgs.nixlore.dev>
In-Reply-To: <183093.rc931021305@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.rc931021305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r931026326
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

> Changes the way completions are written in order to capture runtime
completion of sub-commands and flag.

I was able to execute and see the output for shell completion commands as it is. But as you said 'runtime
completion of sub-commands and flag'. Please explain how I can reproduce/check for such problems.

In case this is not causing problems, I'd prefer to keep this part as it is (concise).
