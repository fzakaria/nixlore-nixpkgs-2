From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Fri, 30 Apr 2021 02:08:17 +0000
Message-ID: <121055.rc623537569@nixpkgs.nixlore.dev>
In-Reply-To: <121055@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#discussion_r623537569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -71,24 +73,7 @@ stdenv.mkDerivation {
> [...]
> -        echo "[$i/512] retrying build, workaround for #66811" >&2
> -        echo "  With clang_7 the build of CFRuntime.c fails intermittently." >&2
> -        echo "  See https://github.com/NixOS/nixpkgs/issues/66811 for more details." >&2
> -        echo >&2
> -        continue
> -    done
> -  '';
> +  buildPhase = "ninja -j $NIX_BUILD_CORES";

```suggestion
  buildPhase = ''
    runHook preBuild

    ninja -j $NIX_BUILD_CORES

    runHook postBuild
  '';
```
