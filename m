From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Thu, 02 Feb 2023 19:04:22 +0000
Message-ID: <211526.c1414224383@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1414224383
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Et7f3 Aha! So it is _that_ problem (which doesn't occur on Linux). Can you try if the following patch fixes it?
> 
> ```diff
> diff --git a/pkgs/development/tools/build-managers/gprbuild/default.nix b/pkgs/development/tools/build-managers/gprbuild/default.nix
> index 3155151ae0f..0677dc8262c 100644
> --- a/pkgs/development/tools/build-managers/gprbuild/default.nix
> +++ b/pkgs/development/tools/build-managers/gprbuild/default.nix
> @@ -6,6 +6,7 @@
>  , which
>  , gnat
>  , xmlada
> +, fixDarwinDylibNames
>  }:
>  
>  stdenv.mkDerivation {
> @@ -25,7 +26,7 @@ stdenv.mkDerivation {
>      gnat
>      gprbuild-boot
>      which
> -  ];
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
>  
>    propagatedBuildInputs = [
>      xmlada
> ```

This patch doesn't fix the issue.
