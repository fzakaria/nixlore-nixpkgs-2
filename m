From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kfctl: init at 1.2.0
Date: Tue, 13 Jul 2021 21:47:25 +0000
Message-ID: <130128.rc669132887@nixpkgs.nixlore.dev>
In-Reply-To: <130128.patch.30ce6d8a0cc5@nixpkgs.nixlore.dev>
References: <130128@nixpkgs.nixlore.dev> <130128.patch.30ce6d8a0cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130128#discussion_r669132887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kfctl/default.nix b/pkgs/applications/networking/cluster/kfctl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    for shell in bash zsh; do
> +      $out/bin/kfctl completion $shell > eksctl.$shell
> +      installShellCompletion eksctl.$shell
> +    done

```suggestion
  installShellCompletion --cmd eksctl \
    --bash <($out/bin/kfctl completion bash) \
    --zsh <($out/bin/kfctl completion zsh)
```
