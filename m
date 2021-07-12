From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.13.0 -> unstable-2021-07-10
Date: Mon, 12 Jul 2021 01:52:29 +0000
Message-ID: <129956.rc667576703@nixpkgs.nixlore.dev>
In-Reply-To: <129956.patch.3dd2dcae4387@nixpkgs.nixlore.dev>
References: <129956@nixpkgs.nixlore.dev> <129956.patch.3dd2dcae4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129956#discussion_r667576703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
> @@ -1,37 +1,37 @@
> [...]
> -      -t $out/share/bash-completion/completions
> -    install -D -m 444 completions/_zola \
> -      -t $out/share/zsh/site-functions
> -    install -D -m 444 completions/zola.fish \
> -      -t $out/share/fish/vendor_completions.d
> +    installShellCompletion --fish completions/zola.fish
> +    installShellCompletion --zsh completions/_zola
> +    installShellCompletion --bash completions/zola.bash

```suggestion
    installShellCompletion --cmd zola \
      --fish completions/zola.fish \
      --zsh completions/_zola \
      --bash completions/zola.bash
```
