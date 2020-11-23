From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 23 Nov 2020 21:30:19 +0000
Message-ID: <103940.rc529008834@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r529008834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    pushd src
> +    nuget sources Disable -Name "nuget.org"
> +    dotnet restore --source ${nugetSource}/lib debug/netcoredbg/SymbolReader.csproj
> +    popd
> +
> +    pushd src/debug/netcoredbg
> +    dotnet build --no-restore -c Release SymbolReader.csproj
> +    popd

```suggestion
      mkdir -p $out/lib

      export HOME=$(mktemp -d)
      export DOTNET_CLI_TELEMETRY_OPTOUT=1
      export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1

      pushd src
      nuget sources Disable -Name "nuget.org"
      dotnet restore --source ${nugetSource}/lib debug/netcoredbg/SymbolReader.csproj
      popd

      pushd src/debug/netcoredbg
      dotnet build --no-restore -c Release SymbolReader.csproj
  popd
```
