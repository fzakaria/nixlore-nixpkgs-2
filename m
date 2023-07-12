From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix for python 3.11
Date: Wed, 12 Jul 2023 00:14:48 +0000
Message-ID: <242877.rc1260415098@nixpkgs.nixlore.dev>
In-Reply-To: <242877.rc1260203511@nixpkgs.nixlore.dev>
References: <242877@nixpkgs.nixlore.dev> <242877.rc1260203511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242877#discussion_r1260415098
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,6 +114,10 @@ stdenv.mkDerivation {
>      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
>    });
>  
> +  postPatch = lib.optional (enablePython && (version == "1.79.0" || version == "1.80.0")) ''
> +    sed -i '/Py_TPFLAGS_HAVE_GC/d' libs/python/src/object/enum.cpp
> +  '';
> +

thanks a lot for your review. I'm pretty sure I tried with those exact stripLen and extraPrefix, but couldn't get them to work, and in the end I got distracted. 
But I'll try again :D
