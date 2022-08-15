From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Mon, 15 Aug 2022 21:53:52 +0000
Message-ID: <172452.rc946159930@nixpkgs.nixlore.dev>
In-Reply-To: <172452.patch.6708c94845c8@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev> <172452.patch.6708c94845c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#discussion_r946159930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -30,6 +31,35 @@ stdenv.mkDerivation rec {
> [...]
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  suffixSalt = lib.replaceStrings ["-" "."] ["_" "_"] stdenv.targetPlatform.config;
> +  wrapperName = "MOLD_WRAPPER";
> +  coreutils_bin = lib.getBin coreutils;
> +  postInstall = let
> +    targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
> +                                          (stdenv.targetPlatform.config + "-");

```suggestion
    targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
```
