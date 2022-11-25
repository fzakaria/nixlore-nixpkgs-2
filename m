From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:08:16 +0000
Message-ID: <202015.rc1032318559@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.cc12a9ae0362@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.cc12a9ae0362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032318559
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -47,7 +46,9 @@
>  
>      preConfigure = ''
>        # we don't want to build a .pkg
> -      sed -i 's/ADD_SUBDIRECTORY(osxinstall)//g' CMakeLists.txt
> +      substituteInPlace CMakeLists.txt \
> +        --replace "IF(APPLE)" "IF(0)" \
> +        --replace "CMAKE_SYSTEM_NAME MATCHES AIX" "APPLE"

I don't think we want this on Linux, do we?
