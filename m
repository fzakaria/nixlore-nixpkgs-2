From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimbo: add shell completions
Date: Mon, 31 May 2021 09:58:35 +0000
Message-ID: <123165.rc642370829@nixpkgs.nixlore.dev>
In-Reply-To: <123165.patch.6e588e5b0eb1@nixpkgs.nixlore.dev>
References: <123165@nixpkgs.nixlore.dev> <123165.patch.6e588e5b0eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123165#discussion_r642370829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
> @@ -12,13 +13,20 @@ buildPythonApplication rec {
> [...]
>    # nimbo tests require an AWS instance
>    doCheck = false;
>    pythonImportsCheck = [ "nimbo" ];
> 
> +  postInstall = ''
> +    installShellCompletion --zsh --name _nimbo <(_NIMBO_COMPLETE=source_zsh $out/bin/nimbo)
> +    installShellCompletion --bash --name nimbo.bash <(_NIMBO_COMPLETE=source_bash $out/bin/nimbo)
> +    installShellCompletion --fish --name nimbo.fish <(_NIMBO_COMPLETE=source_fish $out/bin/nimbo)

```suggestion
    installShellCompletion --cmd nimbo \
      --zsh <(_NIMBO_COMPLETE=source_zsh $out/bin/nimbo) \
      --bash <(_NIMBO_COMPLETE=source_bash $out/bin/nimbo) \
      --fish  <(_NIMBO_COMPLETE=source_fish $out/bin/nimbo)
```
