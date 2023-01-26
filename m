From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: fix zsh completion, suffix all programs to be consistent
Date: Thu, 26 Jan 2023 12:26:09 +0000
Message-ID: <212719.rc1087791258@nixpkgs.nixlore.dev>
In-Reply-To: <212719.patch.48b48bdd0080@nixpkgs.nixlore.dev>
References: <212719@nixpkgs.nixlore.dev> <212719.patch.48b48bdd0080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212719#discussion_r1087791258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/lab/default.nix b/pkgs/applications/version-management/lab/default.nix
> @@ -22,14 +22,16 @@ buildGoModule rec {
> [...]
>      installShellCompletion --cmd lab \
>        --bash <($out/bin/lab completion bash) \
>        --fish <($out/bin/lab completion fish) \
>        --zsh <($out/bin/lab completion zsh)
> +    # make xdg-open overrideable at runtime
> +    wrapProgram $out/bin/lab \
> +      --prefix PATH ":" "${lib.makeBinPath [ git ]}" \
> +      --suffix PATH ":" "${lib.makeBinPath [ xdg-utils ]}"

```suggestion
      --suffix PATH ":" "${lib.makeBinPath [ git xdg-utils ]}"
```
