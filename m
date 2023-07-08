From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 00:07:20 +0000
Message-ID: <242153.rc1256635587@nixpkgs.nixlore.dev>
In-Reply-To: <242153.patch.4d9e8fbb19a7@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.patch.4d9e8fbb19a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256635587
X-GitHub-Login: andrewrk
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

This is here in order to prevent `~/.cache/zig` from being written to. Here is the upstream logic for choosing that directory:

https://github.com/ziglang/zig/blob/0.10.1/src/introspect.zig#L101-L132

Do you have any suggested improvement that would allow us to clean this up and omit `preBuild`?
