From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2022.20 -> 2023.01
Date: Sun, 08 Jan 2023 18:43:11 +0000
Message-ID: <208787.rc1064185881@nixpkgs.nixlore.dev>
In-Reply-To: <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev> <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787#discussion_r1064185881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -39,6 +47,18 @@ stdenv.mkDerivation rec {
>  
>    preBuild = ''
>      export HOME=$(mktemp -d)
> +    # We need to set the target system, because the auto-detection doesn't work that great.
> +    export VFLAGS="-os ${targetSystem} -showcc -skip-unused"
> +    # We also need gc.h in the include path.
> +    export CFLAGS="-I${staticBoehmgc.dev}/include"
> +    export LDFLAGS="-L${staticBoehmgc}/lib"

Does adding the package to buildInputs work?
