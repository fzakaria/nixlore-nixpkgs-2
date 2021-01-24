From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix double quoted strings in one-liners
Date: Sun, 24 Jan 2021 11:10:26 +0000
Message-ID: <110670.rc563275740@nixpkgs.nixlore.dev>
In-Reply-To: <110670.patch.bc0d605cf19c@nixpkgs.nixlore.dev>
References: <110670@nixpkgs.nixlore.dev> <110670.patch.bc0d605cf19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110670#discussion_r563275740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bam/default.nix b/pkgs/development/tools/build-managers/bam/default.nix
> @@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ lua5_3 python ];
>  
> -  buildPhase = ''${stdenv.shell} make_unix.sh'';
> +  buildPhase = "${stdenv.shell}make_unix.sh";
>  
> -  checkPhase = ''${python.interpreter} scripts/test.py'';
> +  checkPhase = "${python.interpreter}scripts/test.py";

```suggestion
  checkPhase = "${python.interpreter} scripts/test.py";
```
