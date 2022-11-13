From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datree: 1.6.42 -> 1.7.3
Date: Sun, 13 Nov 2022 21:35:43 +0000
Message-ID: <200601.rc1020967565@nixpkgs.nixlore.dev>
In-Reply-To: <200601.patch.7f9825881063@nixpkgs.nixlore.dev>
References: <200601@nixpkgs.nixlore.dev> <200601.patch.7f9825881063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200601#discussion_r1020967565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
> @@ -1,47 +1,57 @@
> [...]
>    postInstall = ''
>      for shell in bash fish zsh; do
> -      $out/bin/datree completion $shell > datree.$shell
> -      installShellCompletion datree.$shell
> +      installShellCompletion \
> +        --cmd datree \
> +        --$shell <($out/bin/datree completion $shell)
>      done

```suggestion
    installShellCompletion \
      --cmd datree \
      --bash <($out/bin/datree completion bash) \
      --fish <($out/bin/datree completion fish) \
      --zsh <($out/bin/datree completion zsh)
```
