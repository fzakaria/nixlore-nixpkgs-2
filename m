From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: fix .pc file, add test
Date: Fri, 06 Nov 2020 10:54:22 +0000
Message-ID: <103005.rc518673772@nixpkgs.nixlore.dev>
In-Reply-To: <103005.patch.b5d27eb87c99@nixpkgs.nixlore.dev>
References: <103005@nixpkgs.nixlore.dev> <103005.patch.b5d27eb87c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103005#discussion_r518673772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -156,6 +158,8 @@ in stdenvNoCC.mkDerivation {
>    dontStrip = true;
>    dontPatchELF = true;
>  
> +  passthru.tests = callPackage ./test { };

This should ideally be attribute set containing tests.
