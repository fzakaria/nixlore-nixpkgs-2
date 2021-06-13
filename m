From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Sun, 13 Jun 2021 13:33:16 +0000
Message-ID: <125973.rc650527567@nixpkgs.nixlore.dev>
In-Reply-To: <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r650527567
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -87,10 +90,101 @@ rec {
> [...]
> +      }
> +      ''
> +        mkdir -p $out/bin
> +
> +        echo -n "$testScript" > $out/test-script
> +        ${lib.optionalString (!skipLint) ''
> +          PYFLAKES_BUILTINS="$(
> +            echo -n ${lib.escapeShellArg (lib.concatStringsSep "," dynamicSymbols)},

i found the old name `nodeHostNames` more self-explanatory, because it is really a list of host names.
