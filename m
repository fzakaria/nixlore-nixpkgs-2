From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libconfig: fix static build
Date: Thu, 15 Jul 2021 21:51:21 +0000
Message-ID: <130267.rc670828798@nixpkgs.nixlore.dev>
In-Reply-To: <130267.patch.953d5f5cfaae@nixpkgs.nixlore.dev>
References: <130267@nixpkgs.nixlore.dev> <130267.patch.953d5f5cfaae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130267#discussion_r670828798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libconfig/default.nix b/pkgs/development/libraries/libconfig/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  configureFlags = lib.optional stdenv.targetPlatform.isWindows "--disable-examples";
> +  configureFlags = lib.optional
> +    (stdenv.targetPlatform.isWindows || stdenv.hostPlatform.isStatic)
> +    "--disable-examples";

```suggestion
  configureFlags = lib.optional (stdenv.targetPlatform.isWindows || stdenv.hostPlatform.isStatic) "--disable-examples";
```
