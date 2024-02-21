From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 21 Feb 2024 14:22:35 +0000
Message-ID: <190129.rc1497656815@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1497637811@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1497637811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1497656815
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/allow-missing-pdbs.patch b/pkgs/development/compilers/dotnet/sdk/allow-missing-pdbs.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/build.proj
> ++++ b/build.proj
> +@@ -123,7 +123,7 @@
> +     <CreateSdkSymbolsLayout SdkLayoutPath="$(SdkLayout)"
> +                             AllSymbolsPath="$(UnifiedSymbolsLayout)"
> +                             SdkSymbolsLayoutPath="$(SdkSymbolsLayout)"
> +-                            FailOnMissingPDBs="true" />
> ++                            FailOnMissingPDBs="false" />

I'm currently only using this on darwin, and only in stage0:

```
    ++ lib.optionals stdenv.isDarwin [
      ./sign-apphost.patch
      # /private/tmp/nix-build-dotnet-vmr-8.0.2.drv-0/dotnet-8.0.2/build.proj(123,5): error : Did not find PDBs for the following SDK files:
      # /private/tmp/nix-build-dotnet-vmr-8.0.2.drv-0/dotnet-8.0.2/build.proj(123,5): error : sdk/8.0.102/System.Resources.Extensions.dll
      # /private/tmp/nix-build-dotnet-vmr-8.0.2.drv-0/dotnet-8.0.2/build.proj(123,5): error : sdk/8.0.102/System.CodeDom.dll
      # /private/tmp/nix-build-dotnet-vmr-8.0.2.drv-0/dotnet-8.0.2/build.proj(123,5): error : sdk/8.0.102/FSharp/System.Resources.Extensions.dll
      # /private/tmp/nix-build-dotnet-vmr-8.0.2.drv-0/dotnet-8.0.2/build.proj(123,5): error : sdk/8.0.102/FSharp/System.CodeDom.dll
      ./allow-missing-pdbs.patch
    ];
```

I'll run a few more tests in case it's nondeterministic or something.
