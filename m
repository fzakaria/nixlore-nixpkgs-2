From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Fri, 12 Jan 2024 21:14:46 +0000
Message-ID: <107251.rc1450930082@nixpkgs.nixlore.dev>
In-Reply-To: <107251.rc1450927591@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev> <107251.rc1450927591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#discussion_r1450930082
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -24,33 +30,49 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
>  
>    # May have some issues with root compilation because the bootstrap tool
>    # cannot be used as a login shell for now.
>    FORCE_UNSAFE_CONFIGURE = lib.optionalString (stdenv.hostPlatform.system == "armv7l-linux" || stdenv.isSunOS) "1";
>  
> -  preConfigure = if stdenv.isCygwin then ''
> +  preConfigure = lib.optionals stdenv.isCygwin ''

I reverted it, there are also occurences of `preConfigure = lib.optionals ` in `nixpkgs`. We should fixed them as well.
