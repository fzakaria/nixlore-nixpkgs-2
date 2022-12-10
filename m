From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: init at 1.27.0
Date: Sat, 10 Dec 2022 17:13:24 +0000
Message-ID: <202085.rc1045111233@nixpkgs.nixlore.dev>
In-Reply-To: <202085.patch.409788f4f006@nixpkgs.nixlore.dev>
References: <202085@nixpkgs.nixlore.dev> <202085.patch.409788f4f006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202085#discussion_r1045111233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postInstall = ''
> +    rm ${placeholder "out"}/bin/{codegen,docgen,listdep}
> +    mv ${placeholder "out"}/bin/{cli,supabase}
> +
> +    installShellCompletion --bash --cmd supabase <(${placeholder "out"}/bin/supabase completion bash)
> +    installShellCompletion --fish --cmd supabase <(${placeholder "out"}/bin/supabase completion fish)
> +    installShellCompletion --zsh --cmd supabase <(${placeholder "out"}/bin/supabase completion zsh)

```suggestion
    installShellCompletion --cmd supabase \
      --bash <($out/bin/supabase completion bash) \
      --fish <($out/bin/supabase completion fish) \
      --zsh <($out/bin/supabase completion zsh)
```
