From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 16:41:27 +0000
Message-ID: <122201.rc628770789@nixpkgs.nixlore.dev>
In-Reply-To: <122201.rc628770350@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev> <122201.rc628770350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#discussion_r628770789
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -159,7 +161,12 @@ rec {
> [...]
>              echo -n "$testScript" > $out/test-script
>              ${lib.optionalString (!skipLint) ''
> -              ${python3Packages.black}/bin/black --check --diff $out/test-script
> +              ( # Define the variables
> +                echo "def testScript(subtest, start_all, ${lib.concatStringsSep ", " nodeNames}):"
> +                sed -e 's/^/    /' -e 's/^    $//' <$out/test-script
> +              ) >test-script
> +              ${python3Packages.pyflakes}/bin/pyflakes test-script

It's already possible to run only the linting

```
nix-build -A nixosTests.acme.driver
```

If that's all you want, it's done in this PR (or #122204 which is cherry-picked here).

If you want to have to attributes, one for running the test and one for linting, that's a new requirement that I would prefer to leave out of scope for now.
