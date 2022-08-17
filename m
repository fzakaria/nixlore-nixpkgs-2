From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 11:21:55 +0000
Message-ID: <186975.rc947807671@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc947216062@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc947216062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947807671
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

> This seems to duplicate the `go.GOARM` logic, which also shows that `version` may be unset.

You are right, I originally did this because the `GOARM` variable does not support the `v8` arm version, but after further reading, the `v8` variant is optional since when the arch is set to `arm64`, the variant will automatically be set to `v8`, knowing this, I will migrate the `defaultVariant` to `go.GOARM`.
