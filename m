From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Tue, 02 Aug 2022 10:51:10 +0000
Message-ID: <183093.rc935413298@nixpkgs.nixlore.dev>
In-Reply-To: <183093.rc931021305@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.rc931021305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r935413298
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

My expectation is the previous code to be equivalent to the code you are suggesting. I couldn't reproduce problem. So I'd like to confirm that this is really causing a problem before we change it.
