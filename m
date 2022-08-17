From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 11:49:39 +0000
Message-ID: <186975.rc947831702@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc947216062@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc947216062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947831702
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -75,6 +76,13 @@ let
>    # mapping from the go package.
>    defaultArch = go.GOARCH;
>  
> +  # Add ARM variant support (e.g. v8, v7...)
> +  defaultVariant =
> +    if stdenv.hostPlatform.parsed.cpu.version != null then

> I don't see why this would be necessary. How do you get the right arm image when hostPlatform is x86?
> It's a bit weird, but changing `arch` is the purpose of the `arch` flag.

I make this proposition to prevent the user from compiling a container for another operating system than the nixpkgs host version if they don't use the cross-compiling options built into nix (e.g. `pkgs.pkgsCross.aarch64-multiplatform`...).

But, as you proposed:

> We should also consider deprecating these parameters in favor of `hostPlatform`, which is how the other functions work. Looking at its long git history, it seems that this logic was added in the form of parameters as a quick and dirty shortcut to make things work, rather than as an intentional feature.
> The same control will remain possible via the normal cross compilation support.

I will work on deprecating these flags and implement the same logic as in the other functions

**EDIT:** Done :heavy_check_mark:
