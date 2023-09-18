From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 18 Sep 2023 20:13:16 +0000
Message-ID: <235226.rc1329226011@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259902437@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259902437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1329226011
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  ]);
> +
> +  env = {
> +    CUDAHOSTCXX = "${stdenv.cc}/bin/cc";
> +    NIX_CFLAGS_LINK = lib.optionalString stdenv.isLinux "-fuse-ld=lld";
> +    NIX_LDFLAGS = "-lc -lm";
> +    # protoc uses this variable
> +    LD_LIBRARY_PATH = "${lib.getLib zlib}/lib";

In the hindsight, I'm a bit confused: how exactly does `protoc` use LD_LIBRARY_PATH, and what exactly is it that autoPatchelfHook ends up patchelfing? How does the bulid fail when both autopatchelf and ld_library_path are omitted?
