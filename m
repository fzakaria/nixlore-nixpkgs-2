From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscale: add shell completion and version test
Date: Sat, 10 Sep 2022 17:40:25 +0000
Message-ID: <189811.rc967682751@nixpkgs.nixlore.dev>
In-Reply-To: <189811.patch.5b1242134cbd@nixpkgs.nixlore.dev>
References: <189811@nixpkgs.nixlore.dev> <189811.patch.5b1242134cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189811#discussion_r967682751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pscale/default.nix b/pkgs/development/tools/pscale/default.nix
> @@ -20,10 +26,23 @@ buildGoModule rec {
> [...]
> 
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd ${pname} \
> +      --bash <($out/bin/{pname} completion bash) \
> +      --fish <($out/bin/{pname} completion fish) \
> +      --zsh <($out/bin/{pname} completion zsh)

```suggestion
    installShellCompletion --cmd pscale \
      --bash <($out/bin/pscale completion bash) \
      --fish <($out/bin/pscale completion fish) \
      --zsh <($out/bin/pscale completion zsh)
```
