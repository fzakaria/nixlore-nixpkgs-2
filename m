From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetryPlugins.poetry-plugin-up: init at 0.2.1
Date: Fri, 03 Feb 2023 22:41:58 +0000
Message-ID: <213914.rc1096347146@nixpkgs.nixlore.dev>
In-Reply-To: <213914.rc1094851346@nixpkgs.nixlore.dev>
References: <213914@nixpkgs.nixlore.dev> <213914.rc1094851346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213914#discussion_r1096347146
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

Decided to with a top-level attribute `poetryPlugins` instead. That works nicely with nixpkgs-review.
