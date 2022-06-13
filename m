From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 13 Jun 2022 17:13:39 +0000
Message-ID: <173889.rc895955095@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc888418634@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc888418634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r895955095
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -47,6 +48,10 @@ in stdenv.mkDerivation rec {
>      lttng-ust_2_12
>    ]);
>  
> +  # Fixes cross
> +  nativeBuildInputs = [ autoPatchelfHook ];

I'm not entirely sure why, but without it a cross compiled binary fails as follows:
```console
~/nix/nixpkgs > nix build -Lf . pkgsCross.aarch64-multiplatform.dotnet-sdk_6
~/nix/nixpkgs > ./result/bin/dotnet
./result/bin/dotnet: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
That's with `binfmt` on an x86_64-linux host.
