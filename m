From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Fri, 02 Sep 2022 13:11:44 +0000
Message-ID: <189048.rc961664840@nixpkgs.nixlore.dev>
In-Reply-To: <189048.rc961573179@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev> <189048.rc961573179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#discussion_r961664840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -647,10 +659,13 @@ sub generateXserverConfig {
> [...]
> +    # Generate a basic configuration.nix and flake.nix, unless one already exists.
>      $fn = "$outDir/configuration.nix";
> -    if ($force || ! -e $fn) {
> +    my $flakeFn = "$outDir/flake.nix";
> +    if ($force || ! -e $fn || ! -e $flakeFn) {
>          print STDERR "writing $fn...\n";
> +        print STDERR "writing $flakeFn...\n";
> +        write_file($flakeFn, $flakeConfig);

> A flag to `--create-git-repo` would be welcome, but in another PR.

Seems like a task for `;` instead.
Next thing you know you're adding flags to pass flags to git.
It also interferes with the workflow where the user initializes the repo by cloning their remote.
I'd recommend not to add the flag, especially not before `nix flake init` has a flag to do the same, which I think it shouldn't either.
