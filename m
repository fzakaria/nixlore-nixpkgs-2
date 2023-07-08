From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 14:50:42 +0000
Message-ID: <242153.rc1257289070@nixpkgs.nixlore.dev>
In-Reply-To: <242153.rc1256635587@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.rc1256635587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1257289070
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -62,27 +60,36 @@ stdenv.mkDerivation rec {
>      "-DZIG_TARGET_MCPU=baseline"
>    ];
>  
> +  preBuild = ''
> +    export HOME=$TMPDIR;
> +  '';

> However I do not remember if this is allowed.

https://github.com/NixOS/nixpkgs/issues/189691
