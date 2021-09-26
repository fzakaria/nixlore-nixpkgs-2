From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Sun, 26 Sep 2021 14:50:33 +0000
Message-ID: <139222.rc716215509@nixpkgs.nixlore.dev>
In-Reply-To: <139222.rc716110420@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.rc716110420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r716215509
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, dotnet-sdk ? dotnetCorePackages.sdk_5_0
> +, ... } @ args:
> +
> +assert projectFile == null -> throw "Defining the `projectFile` attribute is required. This is usually an `.csproj`, or `.sln` file.";
> +
> +# TODO: Automatically generate a dependency file when a lockfile is present.
> +# This file is unfortunately almost never present, as Microsoft recommands not to push this in upstream repositories.
> +assert nugetDeps == null -> throw "Defining the `nugetDeps` attribute is required, as to lock the NuGet dependencies. This file can be generated using the `nuget-to-nix` tool.";

I thought this would be nicer, as this way we can create clearer error messages. If not setting a default is prefered, I'll change it to that.
