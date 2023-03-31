From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: add completion
Date: Fri, 31 Mar 2023 09:18:07 +0000
Message-ID: <223926.rc1154237766@nixpkgs.nixlore.dev>
In-Reply-To: <223926.rc1154208291@nixpkgs.nixlore.dev>
References: <223926@nixpkgs.nixlore.dev> <223926.rc1154208291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223926#discussion_r1154237766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -28,45 +29,58 @@ let
> [...]
> -      '';
>  
> -      preCheck = ''
> -        export HOME=$TMPDIR
> -        export TF_SKIP_REMOTE_TESTS=1
> +        installShellCompletion --bash --name terraform $completionBashPath
> +        installShellCompletion --zsh --name terraform $completionZshPath
> +        installShellCompletion --fish --name terraform $completionFishPath

I could have sworn that it was this:

```
        installShellCompletion --zsh --name terraform $completionFishPath
        installShellCompletion --fish --name terraform $completionZshPath
```
