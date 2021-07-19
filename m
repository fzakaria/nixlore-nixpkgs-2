From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-template: 0.1.1 -> 0.1.4
Date: Mon, 19 Jul 2021 21:45:52 +0000
Message-ID: <130580.rc672653771@nixpkgs.nixlore.dev>
In-Reply-To: <130580.rc672317025@nixpkgs.nixlore.dev>
References: <130580@nixpkgs.nixlore.dev> <130580.rc672317025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130580#discussion_r672653771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-template/default.nix b/pkgs/tools/package-management/nix-template/default.nix
> @@ -8,25 +9,35 @@
> [...]
>    # needed for nix-prefetch-url
>    postInstall = ''
>      wrapProgram $out/bin/nix-template \
>        --prefix PATH : ${lib.makeBinPath [ nix ]}
> +
> +    installShellCompletion --bash --cmd nix-template <($out/bin/nix-template completion bash)
> +    installShellCompletion --zsh --cmd nix-template <($out/bin/nix-template completion zsh)
> +    installShellCompletion --fish --cmd nix-template <($out/bin/nix-template completion fish)

I'll keep it for now, but thanks for the correction :)
