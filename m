From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: init at 0.2.0
Date: Wed, 01 Dec 2021 13:13:51 +0000
Message-ID: <148098.rc760171229@nixpkgs.nixlore.dev>
In-Reply-To: <148098.patch.9c5f93a473ea@nixpkgs.nixlore.dev>
References: <148098@nixpkgs.nixlore.dev> <148098.patch.9c5f93a473ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148098#discussion_r760171229
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/colmena/default.nix b/pkgs/tools/admin/colmena/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    for shell in bash fish zsh; do
> +      $out/bin/colmena gen-completions $shell > completions/$shell
> +    done
> +
> +    mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    cp completions/bash $out/share/bash-completion/completions/colmena
> +    cp completions/fish $out/share/fish/vendor_completions.d/colmena.fish
> +    cp completions/zsh $out/share/zsh/site-functions/_colmena

```suggestion
installShellCompletion --cmd colmena \
	--bash <($out/bin/colmena gen-completions bash) \
	--zsh <($out/bin/colmena gen-completions zsh) \
	--fish <$out/bin/colmena gen-completions fish) 
```
