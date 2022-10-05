From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.7.0 -> 0.8.0
Date: Wed, 05 Oct 2022 12:32:15 +0000
Message-ID: <189102.rc987867313@nixpkgs.nixlore.dev>
In-Reply-To: <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
References: <189102@nixpkgs.nixlore.dev> <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189102#discussion_r987867313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -1,17 +1,33 @@
> [...]
> +  ldflags = [ "-X github.com/robinovitch61/wander/cmd.Version=v${version}"
> +              "-X github.com/robinovitch61/wander/cmd.CommitSHA=${commitSHA}" ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd wander \
> +                           --fish <($out/bin/wander completion fish) \
> +                           --bash <($out/bin/wander completion bash) \
> +                           --zsh <($out/bin/wander completion zsh)

```suggestion
    installShellCompletion --cmd wander \
      --fish <($out/bin/wander completion fish) \
      --bash <($out/bin/wander completion bash) \
      --zsh <($out/bin/wander completion zsh)
```
