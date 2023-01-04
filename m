From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioquake3: fix binaries installation location; bump version
Date: Wed, 04 Jan 2023 23:43:04 +0000
Message-ID: <209008.rc1061974181@nixpkgs.nixlore.dev>
In-Reply-To: <209008.rc1061418864@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev> <209008.rc1061418864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008#discussion_r1061974181
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
> @@ -56,6 +57,12 @@ stdenv.mkDerivation {
>      mkdir -p $out/baseq3
>    '';
>  
> +  postInstall = ''
> +    mkdir $out/bin
> +    makeWrapper $out/ioquake3.x86_64 $out/bin/ioquake3
> +    makeWrapper $out/ioq3ded.x86_64 $out/bin/ioq3ded

Thank you. Fixed.

When I realized supported platforms are all `lib.platforms.linux` it became obvious this was something to defer to the package's installer. We now simply specify `COPYBINDIR` to `installFlags`.
