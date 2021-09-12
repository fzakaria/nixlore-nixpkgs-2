From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Sun, 12 Sep 2021 12:34:03 +0000
Message-ID: <137512.rc706831125@nixpkgs.nixlore.dev>
In-Reply-To: <137512.patch.981685745887@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.patch.981685745887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r706831125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -138,6 +138,9 @@ buildPythonApplication rec {
>      echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
>    '';
>  
> +  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.isDarwin && stdenv.isAarch64)
> +    "-Wno-deprecated-declarations";

```suggestion
  NIX_CFLAGS_COMPILE = lib.optional (stdenv.isDarwin && stdenv.isAarch64) "-Wno-deprecated-declarations";
```
