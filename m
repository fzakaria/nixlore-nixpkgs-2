From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipx: remove from python3Packages
Date: Fri, 11 Aug 2023 10:22:30 +0000
Message-ID: <246699.rc1291169771@nixpkgs.nixlore.dev>
In-Reply-To: <246699.patch.71a100d50a5c@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev> <246699.patch.71a100d50a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699#discussion_r1291169771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pipx/default.nix b/pkgs/tools/package-management/pipx/default.nix
> @@ -1,45 +1,42 @@
> [...]
>    ];
> 
> -  nativeCheckInputs = [
> +  postInstall = ''
> +    installShellCompletion --cmd pipx \
> +      --bash <(register-python-argcomplete pipx) \
> +      --fish <(register-python-argcomplete --shell fish pipx) \
> +      --zsh <(register-python-argcomplete pipx)

```suggestion
      --bash <(register-python-argcomplete --shell bash pipx) \
      --fish <(register-python-argcomplete --shell fish pipx) \
      --zsh <(register-python-argcomplete --shell zsh pipx)
```
