From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Tue, 02 Aug 2022 11:08:38 +0000
Message-ID: <183093.rc935432402@nixpkgs.nixlore.dev>
In-Reply-To: <183093.rc931021305@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.rc931021305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r935432402
X-GitHub-Login: JoshVanL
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

Hmm, taking another look I understand your point now. I'm doing the same thing. 

I'll double check that it definitely wasn't working before again. I agree, your previous method is more concise.
