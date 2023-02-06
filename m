From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.Zonemaster*: update
Date: Mon, 06 Feb 2023 14:19:13 +0000
Message-ID: <214925.rc1097435641@nixpkgs.nixlore.dev>
In-Reply-To: <214925.patch.00f5c6f33218@nixpkgs.nixlore.dev>
References: <214925@nixpkgs.nixlore.dev> <214925.patch.00f5c6f33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214925#discussion_r1097435641
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17825,6 +17825,20 @@ let
> [...]
> +  NetIPXS = buildPerlPackage {
> +    pname = "Net-IP-XS";
> +    version = "0.22";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/T/TO/TOMHRR/Net-IP-XS-0.22.tar.gz";
> +      hash = "sha256-JZe0aDizgur3S6XJnD9gpqC1poHsNqFBchJL9E9LGSA=";
> +    };
> +    propagatedBuildInputs = [ IOCapture MathBigInt TestMore TestPod TieSimple ];

```suggestion
    propagatedBuildInputs = [ IOCapture TieSimple ];
```

Running `nixpkgs-review pr 214925` fails as it's unable to find `TestMore` (for some reason, even though it resolves to `null`).

Also: 
- `TestMore` and `MathBigInt` are included in `perl` core so doesn't need to be listed as a dependencies. (You can use `corelist Test::More` to check if it is).
- `TestPod` is an optional test-dependency afaik.

```
Automatic merge went well; stopped before committing as requested
error: undefined variable 'TestMore'

       at /home/sgo/.cache/nixpkgs-review/pr-214925-2/nixpkgs/pkgs/top-level/perl-packages.nix:17835:52:

        17834|     };
        17835|     propagatedBuildInputs = [ IOCapture MathBigInt TestMore TestPod TieSimple ];
             |                                                    ^
        17836|     meta = {
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /run/user/1000/tmpy6jtjl7k; }) failed to run, /run/user/1000/tmpy6jtjl7k was stored inspection
https://github.com/NixOS/nixpkgs/pull/214925 failed to build
```

PS: You can also use (the not-yet-finished) [nix-cpan](https://github.com/stigtsp/nix-cpan/) to generate derivations for perl-packages with:

```
./nix-cpan.pl --generate --module=Net::IP::XS
```
