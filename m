From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Sat, 12 Mar 2022 21:08:31 +0000
Message-ID: <161342.rc825351124@nixpkgs.nixlore.dev>
In-Reply-To: <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r825351124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +      -S ../mysql-${version} -B ../mysql-${version}-build
> +
> +    cmake --build ../mysql-${version}-build --parallel ''${NIX_BUILD_CORES:-1} --target mysqlclient mysqlxclient
> +
> +    export CXXFLAGS="-DV8_COMPRESS_POINTERS=1 -DV8_31BIT_SMIS_ON_64BIT_ARCH=1"
> +
> +    mkdir -p ../v8/lib
> +    cp ${v8}/lib/libv8.a ../v8/lib/libv8_monolith.a

```suggestion
    ln -s ${v8}/lib/libv8.a ../v8/lib/libv8_monolith.a
```
