From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: combine temporal-cli and tctl
Date: Sun, 07 May 2023 14:57:04 +0000
Message-ID: <217280.rc1186867783@nixpkgs.nixlore.dev>
In-Reply-To: <217280.rc1181924202@nixpkgs.nixlore.dev>
References: <217280@nixpkgs.nixlore.dev> <217280.rc1181924202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217280#discussion_r1186867783
X-GitHub-Login: SuperSandro2000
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

Yes but if we are treating temporal-cli like a package then it is expected that it has pname+version.
