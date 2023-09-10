From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: unstable-2023-06-03 -> 0.0.4
Date: Sun, 10 Sep 2023 20:21:03 +0000
Message-ID: <254311.rc1320855717@nixpkgs.nixlore.dev>
In-Reply-To: <254311.rc1320848450@nixpkgs.nixlore.dev>
References: <254311@nixpkgs.nixlore.dev> <254311.rc1320848450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254311#discussion_r1320855717
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -31,12 +32,16 @@ stdenv.mkDerivation {
>      "-DBLISP_USE_SYSTEM_LIBRARIES=ON"
>    ];
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "blisp --version";

Yes. Indeed it does default to: `"${package.meta.mainProgram or package.pname or package.name} --version"`.

TIL.
