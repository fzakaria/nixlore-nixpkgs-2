From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-history-search: init at unstable-23-03-08
Date: Mon, 10 Jul 2023 09:13:39 +0000
Message-ID: <242122.rc1257962262@nixpkgs.nixlore.dev>
In-Reply-To: <242122.patch.b05435b738f2@nixpkgs.nixlore.dev>
References: <242122@nixpkgs.nixlore.dev> <242122.patch.b05435b738f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242122#discussion_r1257962262
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-history-search/default.nix b/pkgs/shells/zsh/zsh-fzf-history-search/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D zsh-fzf-history-search.zsh  --target-directory=$out/share/zsh-fzf-history-search
> +    install -D zsh-fzf-history-search.plugin.zsh  --target-directory=$out/share/zsh-fzf-history-search

```suggestion
    install -D zsh-fzf-history-search{,.plugin}.zsh  --target-directory=$out/share/zsh-fzf-history-search
```
It may be a matter of preference, but I would like to reduce duplication.

Feel free to ignore this,
