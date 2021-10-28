From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Thu, 28 Oct 2021 16:27:48 +0000
Message-ID: <142850.rc738561273@nixpkgs.nixlore.dev>
In-Reply-To: <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r738561273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    # as $0 is used to generate the compdef directive
> +    PATH="$out/bin:$PATH"
> +
> +    for shell in zsh bash; do
> +      scala-cli completions "$shell" > "completions_$shell"
> +      installShellCompletion --name _scala-cli "--$shell" "completions_$shell"
> +      echo "installed completions for $shell"
> +    done

```suggestion
    installShellCompletion --cmd scala-cli \
    	--bash <(scala-cli completions bash) \
    	--zsh <(scala-cli completions zsh)
```
