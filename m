From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.11.0 -> 1.12.4
Date: Tue, 21 Mar 2023 21:38:42 +0000
Message-ID: <218157.rc1144014918@nixpkgs.nixlore.dev>
In-Reply-To: <218157.patch.98df16e2417d@nixpkgs.nixlore.dev>
References: <218157@nixpkgs.nixlore.dev> <218157.patch.98df16e2417d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218157#discussion_r1144014918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -85,17 +89,20 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/bin; cp katago $out/bin;
> -  '' + lib.optionalString enableCuda ''
> +  '' + lib.optionalString (backend == "cuda") ''
>      wrapProgram $out/bin/katago \
>        --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"
> +  '' + lib.optionalString (backend == "tensorrt") ''
> +      wrapProgram $out/bin/katago \
> +        --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"

```suggestion
  '' + lib.optionalString (backend == "cuda" || backend == "tensorrt") ''
    wrapProgram $out/bin/katago \
      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"
```
