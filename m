From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Wed, 26 Oct 2022 16:49:54 +0000
Message-ID: <185507.rc1005935933@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc1004617617@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc1004617617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r1005935933
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/generic.nix b/pkgs/development/compilers/dmd/generic.nix
> @@ -0,0 +1,255 @@
> [...]
> +    if [ -z $enableParallelBuilding ]; then
> +      buildJobs=1
> +    fi
> +
> +    make -C dmd -f posix.mak $buildFlags -j$buildJobs HOST_DMD=${HOST_DMD}
> +    make -C druntime -f posix.mak $buildFlags -j$buildJobs DMD=${pathToDmd}
> +    echo ${tzdata}/share/zoneinfo/ > TZDatabaseDirFile
> +    echo ${curl.out}/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary} > LibcurlPathFile

Done.
