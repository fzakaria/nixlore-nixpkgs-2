From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Fri, 28 May 2021 06:50:35 +0000
Message-ID: <123323.rc641310389@nixpkgs.nixlore.dev>
In-Reply-To: <123323.rc637416947@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.rc637416947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r641310389
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -121,4 +121,38 @@ let
> [...]
>    };
>  
> -in lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform ) (environmentTests // integrationTests // overrideTests)
> +  condaTests = let
> +    requests = callPackage ({
> +        autoPatchelfHook,
> +        fetchurl,
> +        python38,

Thanks. I now modified the test to work for all interpreter versions.
