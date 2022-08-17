From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 10:20:52 +0000
Message-ID: <186975.rc947751293@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc947216062@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc947216062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947751293
X-GitHub-Login: roberth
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

> What about only adding this check in the pullImage function (the only function where the user can set its own arch)

Sounds good.

> with an error message if arch == defaultArch is not true

I don't see why this would be necessary. How would you fetch the right arm image when hostPlatform is x86?
This is a little weird, but changing `arch` is the purpose of the `arch` flag.

What I think we really want is to treat the combination of `arch` and `variant` as one parameter, so that it is either completely based on `hostPlatform`, or completely based on direct user input.

We should also consider deprecating these parameters in favor of `hostPlatform`, which is how the other functions work. Looking at its long git history, it seems that this logic was added in the form of parameters as a quick and dirty shortcut to make things work, rather than as an intentional feature.
The same control will remain possible via the normal cross compilation support.
