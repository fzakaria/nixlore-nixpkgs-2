From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weave-gitops: init at 0.23.0
Date: Wed, 14 Jun 2023 15:07:21 +0000
Message-ID: <231426.rc1229780279@nixpkgs.nixlore.dev>
In-Reply-To: <231426.patch.bef01bd426b7@nixpkgs.nixlore.dev>
References: <231426@nixpkgs.nixlore.dev> <231426.patch.bef01bd426b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231426#discussion_r1229780279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/weave-gitops/default.nix b/pkgs/applications/networking/cluster/weave-gitops/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +  installShellCompletion \
> +    --bash <($out/bin/gitops completion bash 2>/dev/null) \
> +    --fish <($out/bin/gitops completion fish 2>/dev/null) \
> +    --zsh <($out/bin/gitops completion zsh 2>/dev/null)

```suggestion
    installShellCompletion --cmd gitops \
      --bash <($out/bin/gitops completion bash 2>/dev/null) \
      --fish <($out/bin/gitops completion fish 2>/dev/null) \
      --zsh <($out/bin/gitops completion zsh 2>/dev/null)
```
