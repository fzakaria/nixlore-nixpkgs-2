From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: fix llvm backend, add passthru.tests
Date: Sun, 21 Mar 2021 23:00:00 +0000
Message-ID: <101423.rc598352360@nixpkgs.nixlore.dev>
In-Reply-To: <101423.patch.123ec3463804@nixpkgs.nixlore.dev>
References: <101423@nixpkgs.nixlore.dev> <101423.patch.123ec3463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101423#discussion_r598352360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>    LIBRARY_PATH = "${stdenv.cc.libc}/lib";
>  
>    buildInputs = [ gnat zlib ] ++ lib.optional (backend == "llvm") [ llvm ];
> +  propagatedBuildInputs = [] ++ lib.optional (backend == "llvm") [ zlib ];

```suggestion
  propagatedBuildInputs = lib.optionals (backend == "llvm") [ zlib ];
```
