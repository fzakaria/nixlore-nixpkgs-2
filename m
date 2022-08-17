From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 07:34:59 +0000
Message-ID: <186975.rc947551548@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc947216062@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc947216062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947551548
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

`defaultVariant` function is used in different different scopes and some are making no sense to use the check `arch == defaultArch` since the value of the arch in these function is already defined by defaultArch (see the links below).

https://github.com/DarkOnion0/nixpkgs/blob/f818cb157252a2c7aa2faac5847b189a901501ee/pkgs/build-support/docker/default.nix#L553

https://github.com/DarkOnion0/nixpkgs/blob/f818cb157252a2c7aa2faac5847b189a901501ee/pkgs/build-support/docker/default.nix#L862

What about only adding this check in the `pullImage` function (the only function where the user can set its own arch)  with an error message if `arch == defaultArch` is not true ?
