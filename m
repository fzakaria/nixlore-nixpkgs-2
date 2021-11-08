From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/rust: Fix sysroot for cross
Date: Mon, 08 Nov 2021 21:36:06 +0000
Message-ID: <145107.rc745110881@nixpkgs.nixlore.dev>
In-Reply-To: <145107.rc745083927@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev> <145107.rc745083927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107#discussion_r745110881
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rust-src.nix b/pkgs/development/compilers/rust/rust-src.nix
> @@ -1,14 +1,25 @@
> [...]
>    phases = [ "unpackPhase" "installPhase" ];
>    installPhase = ''
>      mv src $out
> -    rm -rf $out/{${if minimalContent
> -      then "ci,doc,etc,grammar,llvm-project,llvm-emscripten,rtstartup,rustllvm,test,tools,vendor,stdarch"
> -      else "ci,doc,etc,grammar,llvm-project,llvm-emscripten,rtstartup,rustllvm,test,vendor"
> -    }}
> +    rm -rf $out/{${lib.concatStringsSep "," ([

@SuperSandro2000 I don't think this list is up to date since the src was reorganized, so I rather deal with that later. Indeed for the rest of the PR, I use `rustLibSrc` instead.
