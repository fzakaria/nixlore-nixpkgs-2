From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: fix building emulated x86_64-darwin with jemalloc on aarch64-darwin
Date: Thu, 29 Sep 2022 23:41:53 +0000
Message-ID: <193403.rc984099497@nixpkgs.nixlore.dev>
In-Reply-To: <193403.patch.3552d5bda0f4@nixpkgs.nixlore.dev>
References: <193403@nixpkgs.nixlore.dev> <193403.patch.3552d5bda0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193403#discussion_r984099497
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -133,6 +136,11 @@ in stdenv.mkDerivation rec {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +  '' + lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) ''
> +    # jemalloc's configure script misdetects the virtual address size on Darwin under Rosetta 2.

Is it disingenuous to say this, since it's really a Rosetta issue? Or is it more clear/simple to just say the issue rather than the root cause?

(Apologies for all the nits.)
