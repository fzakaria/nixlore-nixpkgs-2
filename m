From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: expose libc/c++ stdlib header at runtime
Date: Tue, 18 Aug 2020 06:16:49 +0000
Message-ID: <95733.rc471938158@nixpkgs.nixlore.dev>
In-Reply-To: <95733.patch.11cb98c87343@nixpkgs.nixlore.dev>
References: <95733@nixpkgs.nixlore.dev> <95733.patch.11cb98c87343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95733#discussion_r471938158
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -327,6 +330,27 @@ stdenv.mkDerivation {
> [...]
> +    # Multiple paths should be seperated by colon.
> +    # We don't need this for libc yet, but we should keep the option open and make it consistent with c++.
> +    + optionalString (libc != null) ''
> +      echo ${libc_dev}${libc.incdir or "/include"} > $out/nix-support/cpath
> +    ''
> +    # c++ includes come from gcc
> +    + optionalString (gccForLibs.langCC or false) ''
> +      echo "$(echo ${gccForLibs}/include/c++/*):$(echo ${gccForLibs}/include/c++/*/${targetPlatform.config})" \

Am I correct that gcc only ever contains one directory at those levels?
