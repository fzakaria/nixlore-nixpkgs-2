From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: use platform-agnostic cp format
Date: Thu, 04 Aug 2022 16:19:41 +0000
Message-ID: <184499.rc938000076@nixpkgs.nixlore.dev>
In-Reply-To: <184499.patch.b4de4dc3bfc5@nixpkgs.nixlore.dev>
References: <184499@nixpkgs.nixlore.dev> <184499.patch.b4de4dc3bfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184499#discussion_r938000076
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -118,23 +118,23 @@ in stdenvNoCC.mkDerivation (args // {
>  
>      fetch-deps = writeScript "fetch-${pname}-deps" ''
>        set -euo pipefail

This was also an issue before this PR, but I think all the store paths end up making the generated script a bit difficult to read. I think we should add them all to `PATH` instead with something like this:
```suggestion
      set -euo pipefail

      export PATH="${lib.makeBinPath [ coreutils dotnet-sdk etc ]}"
```

That way we just generate one big line containing all the store paths, and the rest of the script should be a lot more readable. By unsetting `PATH` we also ensure we never accidentally use any dependencies not provided by the script itself.
