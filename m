From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 04:17:18 +0000
Message-ID: <190129.rc965485703@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1100018010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1100018010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965485703
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +    HOME=$(pwd)/fake-home \
> +    DotNetBuildFromSource=true \
> +      ./build.sh /p:ArcadeBuildTarball=true /p:TarballDir=\"$out\" /p:OfficialBuildId=20220101.1
> +  '';
> +
> +in pkgs.clangStdenv.mkDerivation rec {
> +  name = "dotnet-sdk";
> +  version = "6.0.108";

This version should be stored in a variable and reused throughout this file so it's easier to keep it consistent
