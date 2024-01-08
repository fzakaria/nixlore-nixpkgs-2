From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:02:39 +0000
Message-ID: <190129.rc1445453618@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445453618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +    # The build process tries to overwrite some things in the sdk (e.g.
> +    # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
> +    cp -Tr ${dotnetSdk} .dotnet
> +    chmod -R +w .dotnet
> +    # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +    # find .dotnet -exec touch -t 198001010000.00 {} +
> +
> +    HOME=$(pwd)/fake-home \

```suggestion
    HOME=$(mktemp -d) \
```
