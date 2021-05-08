From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 17:33:13 +0000
Message-ID: <122201.rc628775899@nixpkgs.nixlore.dev>
In-Reply-To: <122201.rc628775658@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev> <122201.rc628775658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#discussion_r628775899
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -159,7 +171,10 @@ rec {
>  
>              echo -n "$testScript" > $out/test-script
>              ${lib.optionalString (!skipLint) ''
> -              ${python3Packages.black}/bin/black --check --diff $out/test-script
> +              PYFLAKES_BUILTINS="$(
> +                echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeNames)},

Eeek, so this essentially means that you can create colliding nodes?
