From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: several usability improvements
Date: Fri, 09 Sep 2022 09:52:21 +0000
Message-ID: <190403.rc966861324@nixpkgs.nixlore.dev>
In-Reply-To: <190403@nixpkgs.nixlore.dev>
References: <190403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190403#discussion_r966861324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -105,8 +105,21 @@ stdenv.mkDerivation rec {
> [...]
> +      "aarch64-darwin" = "osx-arm64";
> +    };
> +
> +    # Convert a "stdenv.hostPlatform.system" to a dotnet RID
> +    systemToDotnetRid = system: if builtins.hasAttr "${system}" runtimeIdentifierMap
> +      then
> +        runtimeIdentifierMap.${system}
> +      else throw "unsupported platform ${system}";

```suggestion
    systemToDotnetRid = runtimeIdentifierMap.${system} or throw "unsupported platform ${system}";
```
