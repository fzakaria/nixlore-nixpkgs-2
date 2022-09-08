From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:16:55 +0000
Message-ID: <190129.rc965885474@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965501859@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965501859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965885474
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +
> +  postUnpack = ''
> +    # The build process tries to overwrite some things in the sdk (e.g.
> +    # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
> +    cp -Tr ${bootstrap-sdk} $sourceRoot/.dotnet
> +    chmod -R +w $sourceRoot/.dotnet
> +    # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +    find "$sourceRoot" -exec touch -t 198001010000.00 {} +

As above, we're copying things from /nix/store that later get zipped up, and zip will complain.  There are other examples of doing this in nixpkgs.  Perhaps we should have some sort of 'deterministic zip wrapper' :thinking:
