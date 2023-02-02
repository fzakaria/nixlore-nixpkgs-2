From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetryPlugins.poetry-plugin-up: init at 0.2.1
Date: Thu, 02 Feb 2023 17:32:44 +0000
Message-ID: <213914.rc1094851346@nixpkgs.nixlore.dev>
In-Reply-To: <213914.patch.72fc45dc8032@nixpkgs.nixlore.dev>
References: <213914@nixpkgs.nixlore.dev> <213914.patch.72fc45dc8032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213914#discussion_r1094851346
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -16,120 +15,28 @@ let
> [...]
> +      # Propagating dependencies leaks them through $PYTHONPATH which causes issues
> +      # when used in nix-shell.
> +      postFixup = ''
> +        rm $out/nix-support/propagated-build-inputs
> +      '';
> +
> +      passthru = {
> +        inherit plugins withPlugins;

What about adding
```suggestion
        inherit plugins withPlugins withAllPlugins;
```
and adding a corresponding expression to `all-packages.nix`. That's an easy way to ensure the plugins are built by hydra.
