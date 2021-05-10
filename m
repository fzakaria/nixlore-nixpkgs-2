From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheesy-cli: init at 4.0.11
Date: Mon, 10 May 2021 23:05:51 +0000
Message-ID: <121531.rc629737816@nixpkgs.nixlore.dev>
In-Reply-To: <121531.patch.f944147dbb9b@nixpkgs.nixlore.dev>
References: <121531@nixpkgs.nixlore.dev> <121531.patch.f944147dbb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121531#discussion_r629737816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sheesy-cli/default.nix b/pkgs/tools/security/sheesy-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    Security
> +  ]));
> +
> +  postInstall = ''
> +    for shell in bash fish zsh; do
> +      $out/bin/sy completions $shell > sy.$shell
> +      installShellCompletion sy.$shell
> +    done

```suggestion
    installShellCompletion --cmd sy \
      --bash <($out/bin/sy completions bash)
      --fish <($out/bin/sy completions fish)
      --zsh <($out/bin/sy completions zsh)
```
