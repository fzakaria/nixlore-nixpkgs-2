From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.rider: fix startup
Date: Fri, 09 Sep 2022 03:06:44 +0000
Message-ID: <189412.rc966582874@nixpkgs.nixlore.dev>
In-Reply-To: <189412.patch.c1ad7b905659@nixpkgs.nixlore.dev>
References: <189412@nixpkgs.nixlore.dev> <189412.patch.c1ad7b905659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189412#discussion_r966582874
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -222,13 +224,17 @@ let
> [...]
>        postPatch = lib.optionalString (!stdenv.isDarwin) (attrs.postPatch + ''
> +        interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
> +        patchelf --set-interpreter $interp lib/ReSharperHost/linux-x64/Rider.Backend
> +
>          rm -rf lib/ReSharperHost/linux-x64/dotnet
>          mkdir -p lib/ReSharperHost/linux-x64/dotnet/
>          ln -s ${dotnet-sdk_6}/bin/dotnet lib/ReSharperHost/linux-x64/dotnet/dotnet
> +        ln -s ${dotnet-sdk_6}/{host,shared} lib/ReSharperHost/linux-x64/dotnet/

Should we just link the entirety of `dotnet-sdk_6`?
```bash
rm -rf lib/ReSharperHost/linux-x64/dotnet
ln -s ${pkgs.dotnet-sdk_6} lib/ReSharperHost/linux-x64/dotnet
```
