From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 23 Nov 2020 21:30:38 +0000
Message-ID: <103940.rc529009024@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r529009024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    dotnet build --no-restore -c Release SymbolReader.csproj
> +    popd
> +    '';
> +
> +    installPhase = ''
> +    pushd src/debug/netcoredbg
> +    dotnet publish --no-restore -o $out/lib -c Release SymbolReader.csproj
> +    popd

```suggestion
    pushd src/debug/netcoredbg
        dotnet publish --no-restore -o $out/lib -c Release SymbolReader.csproj
      popd
```
