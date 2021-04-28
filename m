From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Wed, 28 Apr 2021 22:52:38 +0000
Message-ID: <120903.rc622619163@nixpkgs.nixlore.dev>
In-Reply-To: <120903.rc622618329@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev> <120903.rc622618329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#discussion_r622619163
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
> @@ -28,20 +31,34 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optional stdenv.isDarwin "APPEND_LINKFLAGS=-liconv";
>  
>    preBuild = ''
> -    sconsFlagsArray+=("PATH=$PATH")
> +    sconsFlagsArray+=(
> +      "PATH=$PATH"
> +      "CC=$CC"
> +      "CXX=$CXX"

No. That is already in the value of $CC/$CXX
