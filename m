From: "omajid" <omajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 21 Feb 2024 14:35:46 +0000
Message-ID: <190129.rc1497687555@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1497637811@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1497637811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1497687555
X-GitHub-Login: omajid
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

Thanks. That's very interesting. I see this issue only on some environments that are running linux + s390x.
