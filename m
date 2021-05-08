From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 15:59:18 +0000
Message-ID: <122201.rc628766691@nixpkgs.nixlore.dev>
In-Reply-To: <122201.patch.56d9637119ef@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev> <122201.patch.56d9637119ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#discussion_r628766691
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

Hm, I wonder whether there is a more elegant way to define this, since this could case all kinds of trouble we probably aren't aware of right now. One (pretty bad) example would be if you were doing something like this:

```nix
{
  testScript = ''
    machine.succeed('something
      where spaces are important')
  '';
}
