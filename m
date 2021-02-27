From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Sat, 27 Feb 2021 19:46:09 +0000
Message-ID: <114297.rc584181114@nixpkgs.nixlore.dev>
In-Reply-To: <114297.rc584175661@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.rc584175661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r584181114
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -54,27 +59,9 @@ stdenv.mkDerivation {
> [...]
> -      -I${Mojolicious-8-35}/${perl.libPrefix} \
> -      -I${perlPackages.TAPParserSourceHandlerpgTAP}/${perl.libPrefix} \
> -      -I${MojoIOLoopForkCall-0-20}/${perl.libPrefix} \
> -      -I${perlPackages.IOPipely}/${perl.libPrefix} \
> -      "
> +    substituteInPlace $out/bin/znapzend      --replace "${perl}/bin/perl" "${perl'}/bin/perl"
> +    substituteInPlace $out/bin/znapzendzetup --replace "${perl}/bin/perl" "${perl'}/bin/perl"
> +    substituteInPlace $out/bin/znapzendztatz --replace "${perl}/bin/perl" "${perl'}/bin/perl"

Right, it's actually useless: I have just checked.
