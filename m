From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Thu, 23 Dec 2021 20:14:14 +0000
Message-ID: <131833.rc774762875@nixpkgs.nixlore.dev>
In-Reply-To: <131833.patch.177e4ff31fc5@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev> <131833.patch.177e4ff31fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#discussion_r774762875
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chez-racket/shared.nix b/pkgs/development/compilers/chez-racket/shared.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  postPatch = ''
> +    export ZLIB="$(find ${zlib.out}/lib -type f | sort | head -n1)"
> +    export LZ4="$(find ${lz4.out}/lib -type f | sort | head -n1)"
> +  '';
> +
> +  nativeBuildInputs = lib.optional stdenv.isDarwin darwin.cctools;

I was able to get this working on aarch64-darwin by adding `darwin.autoSignDarwinBinaries` to `nativeBuildInputs`:
```nix
nativeBuildInputs = lib.optional stdenv.isDarwin [darwin.cctools darwin.autoSignDarwinBinariesHook];
```

Built and ran the REPL with these results:
```
[nix-shell:~/.cache/nixpkgs-review/rev-a9f68fe379318d19830db01846db215359bb8598]$ ./results/chez-racket/bin/scheme
Chez Scheme Version 9.5.7.2
Copyright 1984-2021 Cisco Systems, Inc.

> (+ 3 4)
7
> (exit)
```
