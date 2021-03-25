From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfutils: adds support for debuginfod
Date: Thu, 25 Mar 2021 16:51:08 +0000
Message-ID: <112454.rc601668415@nixpkgs.nixlore.dev>
In-Reply-To: <112454.rc598118832@nixpkgs.nixlore.dev>
References: <112454@nixpkgs.nixlore.dev> <112454.rc598118832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112454#discussion_r601668415
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -52,17 +54,25 @@ stdenv.mkDerivation rec {
> [...]
>    hardeningDisable = [ "format" ];
>  
>    # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
>    # as the host-bzip2 will be in the path.
>    nativeBuildInputs = [ m4 bison flex gettext bzip2 ]
> -    ++ lib.optional stdenv.hostPlatform.isMusl [ pkg-config autoreconfHook ];
> +    ++ lib.optional stdenv.hostPlatform.isMusl [ pkg-config autoreconfHook ]
> +    ++ lib.optional enableDebuginfod [ pkg-config ];

good catch, fixed in  #117599
