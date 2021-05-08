From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 16:36:20 +0000
Message-ID: <122201.rc628770350@nixpkgs.nixlore.dev>
In-Reply-To: <122201.patch.56d9637119ef@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev> <122201.patch.56d9637119ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#discussion_r628770350
X-GitHub-Login: andir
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

Can we move the actual linting into build that is detached from the rest? It is gaining a lot of complexity (comparatively).

Probably good to have a build for the script that passes if linting succeeded (unless disabled?). Having an attribute to tests that disable the whole formatting story could be really useful for debugging. We can probably enforce proper formatting for nixpkgs.
