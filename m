From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sun, 11 Oct 2020 02:08:31 +0000
Message-ID: <100085.rc502854540@nixpkgs.nixlore.dev>
In-Reply-To: <100085.rc502820869@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.rc502820869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502854540
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      sha256 = "TC/YrHrMzdlwicJ3oJ/TjwhkufmV3ypemgyqhMmVut4=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ gcc ];
> +
> +  makeFlags = [
> +    "CFLAGS=-O2"

Without this, building on darwin we have
```
no configure script, doing nothing
building
build flags: -j4 -l4 SHELL=/nix/store/smimdn17mp2ih6nfxwl78mswwdkmcm56-bash-4.4-p23/bin/bash PREFIX=/nix/store/wsf474xndkig4zk8q5ii5npwjd13xl28-miranda-2.066
gcc -w    -c -o big.o big.c
/nix/store/smimdn17mp2ih6nfxwl78mswwdkmcm56-bash-4.4-p23/bin/bash: gcc: command not found
make: *** [<builtin>: big.o] Error 127
builder for '/nix/store/mwpv3hks09q1f4aw406d4jn1acjbymgr-miranda-2.066.drv' failed with exit code 2
error: build of '/nix/store/mwpv3hks09q1f4aw406d4jn1acjbymgr-miranda-2.066.drv' failed
```
