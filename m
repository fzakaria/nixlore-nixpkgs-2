From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Wed, 24 Aug 2022 03:59:30 +0000
Message-ID: <185297.rc953318116@nixpkgs.nixlore.dev>
In-Reply-To: <185297.rc953138020@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev> <185297.rc953138020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#discussion_r953318116
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/libbfd.nix b/pkgs/development/tools/misc/binutils/libbfd.nix
> @@ -0,0 +1,55 @@
> [...]
> +  patches = binutils-unwrapped.patches ++ [
> +    ./build-components-separately.patch
> +  ];
> +
> +  # We just want to build libbfd
> +  postPatch = ''
> +    cd bfd
> +  '';

`sourceRoot` would require us knowing the extracted path (which probably isn't a good idea to rely on), and will break patches.
