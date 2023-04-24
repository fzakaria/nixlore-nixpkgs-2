From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 20:04:38 +0000
Message-ID: <227057.rc1175731425@nixpkgs.nixlore.dev>
In-Reply-To: <227057.patch.e73da62a1d41@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev> <227057.patch.e73da62a1d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#discussion_r1175731425
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -174,6 +174,12 @@ stdenv.mkDerivation {
>      inherit boostBuildPatches;
>    };
>  
> +  postPatch =
> +    if lib.versionAtLeast version "1.82" then
> +      "patchShebangs tools/build/src/engine/build.sh"
> +    else
> +      null;

```suggestion
```

Already done in `pkgs/development/tools/boost-build/default.nix`.
