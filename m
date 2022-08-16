From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Tue, 16 Aug 2022 20:20:42 +0000
Message-ID: <186975.rc947216062@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947216062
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

```suggestion
  defaultVariant = arch:
    if stdenv.hostPlatform.parsed.cpu.version != null && arch == defaultArch then
```
