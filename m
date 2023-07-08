From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 01:36:44 +0000
Message-ID: <242153.rc1256729319@nixpkgs.nixlore.dev>
In-Reply-To: <242153.rc1256635587@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.rc1256635587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256729319
X-GitHub-Login: AndersonTorres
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

The problem is that, as I have said, Zig itself needs a cache directory.
Then this cache needs to be set somehow. It would make no sense to remove Zig caching .

In light of this, the best you can do is already done: an env var that holds this cache (and a failsafe default).

I  have changed this code accordingly.
