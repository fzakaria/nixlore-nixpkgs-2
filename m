From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Mon, 11 Apr 2022 09:04:08 +0000
Message-ID: <161342.rc847103536@nixpkgs.nixlore.dev>
In-Reply-To: <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r847103536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +  sourceRoot = "mysql-shell-${version}-src";
> +
> +  postPatch = ''
> +    patch /build/mysql-${version}/cmake/fido2.cmake ${./fido2.cmake.patch}
> +
> +    substituteInPlace /build/mysql-${version}/cmake/libutils.cmake --replace /usr/bin/libtool libtool
> +    substituteInPlace /build/mysql-${version}/cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool

We shouldn't reference `/build`. Please use a relative path.
