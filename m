From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: combine temporal-cli and tctl
Date: Mon, 01 May 2023 21:58:15 +0000
Message-ID: <217280.rc1181924202@nixpkgs.nixlore.dev>
In-Reply-To: <217280.patch.f326911cb926@nixpkgs.nixlore.dev>
References: <217280@nixpkgs.nixlore.dev> <217280.patch.f326911cb926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217280#discussion_r1181924202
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

```suggestion
  pname = "temporal-cli";
  inherit (tctl) version;
  name = "${pname}-${version}";
```
