From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: Install shell completion files
Date: Sat, 04 Feb 2023 09:41:34 +0000
Message-ID: <214386.rc1096510418@nixpkgs.nixlore.dev>
In-Reply-To: <214386.rc1096193413@nixpkgs.nixlore.dev>
References: <214386@nixpkgs.nixlore.dev> <214386.rc1096193413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214386#discussion_r1096510418
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-cli/default.nix b/pkgs/development/embedded/arduino/arduino-cli/default.nix
> @@ -46,7 +59,9 @@ if stdenv.isLinux then
>  
>      extraInstallCommands = ''
>        mv $out/bin/$name $out/bin/arduino-cli
> +      cp -r ${pkg.outPath}/share $out/share
>      '';
> +    passthru.pureGoPkg = pkg;

> Why is it here?

I think it's useful to be able to inspect this package when one wishes to make changes to the Fhs wrapping package. It should also be slightly easier to override it when this passthru is available. To make it completely easy to override the wrapped and the wraping packages, further changes are needed, but I was thinking this is a good start..

Perhaps the maintainer would like to see a separate commit / separate PR that will enable full overriding of the package, and I'll remove this line for this commit..
