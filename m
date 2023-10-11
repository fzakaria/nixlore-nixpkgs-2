From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 11 Oct 2023 00:45:16 +0000
Message-ID: <251527.rc1353732444@nixpkgs.nixlore.dev>
In-Reply-To: <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1353732444
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -33,37 +32,39 @@ let
> [...]
>      (substituteAll {
>        src = ./0002-Add-clang-header-path.patch;
> -      clang_include = "${clang.cc.lib}/lib/clang/${clang.cc.version}/include";
> +      clang_include = "${clang.cc.lib}/lib/clang/${llvmMajor}/include";
>      })
>  
>      #TODO(muscaln): Find a better way to fix build ID on darwin
>      ./0003-Use-out-path-as-build-id-on-darwin.patch

FYI this is https://github.com/NixOS/nixpkgs/issues/178366 (CC @muscaln)
Kinda unrelated to the PR but wanted to note it.
