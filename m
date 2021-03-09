From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: cross-compilation fixes
Date: Tue, 09 Mar 2021 01:17:18 +0000
Message-ID: <115195.rc589867596@nixpkgs.nixlore.dev>
In-Reply-To: <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
References: <115195@nixpkgs.nixlore.dev> <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115195#discussion_r589867596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -83,197 +71,251 @@ let
> [...]
> +        runHook postBuild
> +      '';
> +
>      wrapperArgs = [
> -      "--prefix PATH : ${lib.makeBinPath [ stdenv.cc gdb ]}:${
> +      "--prefix PATH : ${lib.makeBinPath [ buildPackages.gdb ]}:${
>          placeholder "out"
>        }/bin"

```suggestion
      "--prefix PATH : ${lib.makeBinPath [ buildPackages.gdb ]}:${placeholder "out"}/bin"
```
