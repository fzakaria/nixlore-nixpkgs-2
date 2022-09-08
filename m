From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 04:27:01 +0000
Message-ID: <190129.rc965489314@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1100018010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1100018010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965489314
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +    git remote add origin https://github.com/dotnet/installer.git
> +    patch -p1 < ${./0001-make-tarball-deterministic.patch}
> +    jq '.tools=(.tools|.dotnet="6.0.107"|del(.runtimes))' global.json > global.json~
> +    mv global.json~ global.json
> +    patchShebangs *.sh
> +    HOME=$(pwd)/fake-home \
> +    DotNetBuildFromSource=true \
> +      ./build.sh /p:ArcadeBuildTarball=true /p:TarballDir=\"$out\" /p:OfficialBuildId=20220101.1

This seems to actually build the SDK, shouldn't this command be in the `clangStdenv` derivation?
