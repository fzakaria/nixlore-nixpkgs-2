From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 04:14:40 +0000
Message-ID: <190129.rc965484720@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1100018010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1100018010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965484720
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +          if isELF "$p"; then
> +            echo "Patchelfing $p"
> +            patchelf \
> +              --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
> +              "$p" ||:
> +            patchelf \
> +              --set-rpath "${binary-rpath}" \
> +              "$p" ||:

These can also be combined:
```suggestion
            patchelf \
              --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
              --set-rpath "${binary-rpath}" \
              "$p" ||:
```
