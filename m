From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Thu, 27 Jan 2022 20:58:56 +0000
Message-ID: <144452.rc793994189@nixpkgs.nixlore.dev>
In-Reply-To: <144452.rc747503270@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.rc747503270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r793994189
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -290,4 +298,10 @@ stdenv.mkDerivation ({
> [...]
>  
>  // optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
> +
> +// optionalAttrs stdenv.targetPlatform.isXtensa {
> +  postPatch = ''
> +    cp -RT ${espressifXtensaOverlays targetPlatform}/gcc .
> +  '';
> +}

So we take out everything including shebang patching? I think this is worth a comment that this is really what we want.
