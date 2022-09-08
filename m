From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:50:06 +0000
Message-ID: <190129.rc965929571@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965485703@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965485703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965929571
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

Update: since it seems like it needs the previous version for the bootstrap and the current for the build itself, then I think it can be kept as is, I thought it might've been a mistake but it is not the case.
