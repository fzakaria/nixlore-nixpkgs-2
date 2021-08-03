From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dictu: init at 0.19.0
Date: Tue, 03 Aug 2021 17:09:07 +0000
Message-ID: <132540.rc681948843@nixpkgs.nixlore.dev>
In-Reply-To: <132540.patch.92e201e93875@nixpkgs.nixlore.dev>
References: <132540@nixpkgs.nixlore.dev> <132540.patch.92e201e93875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132540#discussion_r681948843
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dictu/default.nix b/pkgs/development/compilers/dictu/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i src/CMakeLists.txt \
> +        -e 's/find_library(SQLITE.*$/find_package(SQLite3 REQUIRED)/' \
> +        -e 's/if(NOT SQLITE_LIB)/if(FALSE)/' \
> +        -e 's/{SQLITE_LIB}/{SQLite3_LIBRARIES}/' \
> +        -e 's/INCLUDE_SQLITE_LIB/SQLite3_INCLUDE_DIRS/'
> +  '' + lib.optionalString (!enableLTO) ''

this first bit could plausibly be a patch file...
