From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.7.0_=E2=86=92_1.7.1?=
Date: Tue, 04 Oct 2022 22:10:41 +0000
Message-ID: <194481.rc987371380@nixpkgs.nixlore.dev>
In-Reply-To: <194481.patch.2bb9abc7623d@nixpkgs.nixlore.dev>
References: <194481@nixpkgs.nixlore.dev> <194481.patch.2bb9abc7623d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194481#discussion_r987371380
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
> @@ -45,11 +46,15 @@ stdenv.mkDerivation rec {
>      "-DEXTERNAL_FMT=ON"
>    ] ++ lib.optional withLuaJIT "-DWITH_LUAJIT:BOOL=ON";
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +  };

:+1: for adding this [sanity test](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion).
