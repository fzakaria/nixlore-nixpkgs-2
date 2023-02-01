From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Wed, 01 Feb 2023 07:21:05 +0000
Message-ID: <211231.rc1092842321@nixpkgs.nixlore.dev>
In-Reply-To: <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1092842321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -18,118 +19,153 @@ let
> [...]
> +  wrapPoetry = { plugins ? [] }: let
> +    wrapNoPlugins = ''
> +      ln -s ${unwrapped}/bin/poetry $out/bin/poetry
> +    '';
> +
> +    wrapWithPlugins = ''
> +      buildPythonPath $plugins
> +      makeWrapper ${unwrapped}/bin/poetry $out/bin/poetry --suffix PYTHONPATH : "$program_PYTHONPATH"

This is basically a no-op if `$program_PYTHONPATH` is empty. Is there a specific reason you're using a different wrapper in that case?
