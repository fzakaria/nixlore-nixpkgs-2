From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] WIP: GCC with separated runtime libraries
Date: Sun, 22 Aug 2021 21:09:09 +0000
Message-ID: <132343.rc693557414@nixpkgs.nixlore.dev>
In-Reply-To: <132343.patch.6c23699ee3d3@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev> <132343.patch.6c23699ee3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343#discussion_r693557414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix b/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  makeFlags = [ "MULTIBUILDTOP:=../" ];
> +
> +  postInstall = ''
> +    moveToOutput "lib/gcc/${stdenv.hostPlatform.config}/${version}/include" "$dev"
> +    mkdir -p "$out/lib" "$dev/include"
> +    ln -s "$out/lib/gcc/${stdenv.hostPlatform.config}/${version}"/* "$out/lib"
> +    ln -s "$dev/lib/gcc/${stdenv.hostPlatform.config}/${version}/include"/* "$dev/include/"
> +  '';

Meta is missing.
