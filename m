From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Fri, 02 Sep 2022 11:55:02 +0000
Message-ID: <189048.rc961596349@nixpkgs.nixlore.dev>
In-Reply-To: <189048.rc961573179@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev> <189048.rc961573179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#discussion_r961596349
X-GitHub-Login: MatthewCroughan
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

@zimbatm There is no dependency on a git repository. This is a recommendation, but not a hard requirement of Flakes. A flag to `--create-git-repo` would be welcome, but in another PR.
