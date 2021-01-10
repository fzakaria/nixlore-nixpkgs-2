From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 20:43:29 +0000
Message-ID: <92708.rc554620174@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554620174
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -17,15 +18,25 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  outputs = [ "bin" "dev" "out" "man" "doc" ];
> +  # FreeImage needs this patch
> +  patches = [ ./headers.patch ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  outputs = [ "bin" "dev" "dev_private" "out" "man" "doc" ];

dev_private lacks motivation in code and in the commit message. What is this for? (No I am not reading the whole thread if I need to find this out when seeing a non-standard output in the code)
