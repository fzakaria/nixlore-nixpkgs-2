From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-cli: fix shebangs
Date: Wed, 18 May 2022 22:55:32 +0000
Message-ID: <173311.rc876443722@nixpkgs.nixlore.dev>
In-Reply-To: <173311.patch.27a581c8f67e@nixpkgs.nixlore.dev>
References: <173311@nixpkgs.nixlore.dev> <173311.patch.27a581c8f67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173311#discussion_r876443722
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix b/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
> @@ -15,6 +15,14 @@ buildGoModule rec {
> [...]
>    doCheck = false;
>  
> +  preBuild = ''
> +    files=(
> +      .buildkite/steps/lint.sh
> +      .buildkite/steps/run-local.sh
> +    )
> +    patchShebangs "''${files[@]}"

```suggestion
    patchShebangs ".buildkite/steps/{lint.sh,run-local.sh}"
```
