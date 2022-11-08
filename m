From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Tue, 08 Nov 2022 14:54:06 +0000
Message-ID: <194670.rc1016736854@nixpkgs.nixlore.dev>
In-Reply-To: <194670.rc1016501966@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev> <194670.rc1016501966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#discussion_r1016736854
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
> @@ -1,68 +1,81 @@
> [...]
> -      '' else ''
> -        (cd 3rdParty/boost/1.69.0 && patch -p1 < ${../../../development/libraries/boost/pthread-stack-min-fix.patch})
> -      ''}
> -    '';
> +  # prevent failing with "cmake-3.13.4/nix-support/setup-hook: line 10: ./3rdParty/rocksdb/RocksDBConfig.cmake.in: No such file or directory"
> +  dontFixCmake = true;
> +  NIX_CFLAGS_COMPILE = "-Wno-error";
> +  preConfigure = "patchShebangs utils";

Thank you! https://github.com/NixOS/nixpkgs/pull/200210
