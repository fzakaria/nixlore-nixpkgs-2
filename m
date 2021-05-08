From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 17:27:32 +0000
Message-ID: <122201.rc628775286@nixpkgs.nixlore.dev>
In-Reply-To: <122201.rc628766691@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev> <122201.rc628766691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#discussion_r628775286
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -161,7 +161,12 @@ rec {
>  
>              echo -n "$testScript" > $out/test-script
>              ${lib.optionalString (!skipLint) ''
> -              ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
> +              ( # Define the variables
> +                echo "def testScript(subtest, start_all, ${lib.concatStringsSep ", " nodeNames}):"

@roberth: After digging through the code, I've found `PYFLAKES_BUILTINS`, which IMO is a better solution. I've added this as a squash-commit.
