From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: combine temporal-cli and tctl
Date: Tue, 02 May 2023 01:07:43 +0000
Message-ID: <217280.rc1182001531@nixpkgs.nixlore.dev>
In-Reply-To: <217280.rc1181924202@nixpkgs.nixlore.dev>
References: <217280@nixpkgs.nixlore.dev> <217280.rc1181924202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217280#discussion_r1182001531
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,35 +1,83 @@
> [...]
> +      installShellCompletion --cmd tctl \
> +        --bash <($out/bin/tctl completion bash) \
> +        --zsh <($out/bin/tctl completion zsh)
> +    '';
>    };
> +in
> +symlinkJoin {
> +  name = "temporal-cli-${tctl.version}";

Isn't `name` enough for `symlinkJoin`?
