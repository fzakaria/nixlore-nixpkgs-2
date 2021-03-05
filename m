From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Fri, 05 Mar 2021 19:58:24 +0000
Message-ID: <114628.c791647843@nixpkgs.nixlore.dev>
In-Reply-To: <114628@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#issuecomment-791647843
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need cosmopolitan.a? It is 51MB of the ~70MB the package is.
> 
> ```
> drwxrwxr-x hotpi hotpi 4.0 KB Fri Mar  5 17:54:51 2021 results
> └── lrwxrwxrwx hotpi hotpi 74 B Fri Mar  5 17:54:51 2021 cosmopolitan ⇒ /nix/store/kra2d7gl7db0spa1yx2d0p0wfksp1wny-cosmopolitan-unstable-20210228
>    ├── dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970 bin
>    │  └── .r-xr-xr-x root root 534 B Thu Jan  1 01:00:01 1970 cosmoc
>    └── dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970 lib
>       ├── .r-xr-xr-x root root  91 KB Thu Jan  1 01:00:01 1970 ape.lds
>       ├── .r-xr-xr-x root root  20 KB Thu Jan  1 01:00:01 1970 ape.o
>       ├── .r-xr-xr-x root root  51 MB Thu Jan  1 01:00:01 1970 cosmopolitan.a
>       ├── .r-xr-xr-x root root 3.4 KB Thu Jan  1 01:00:01 1970 crt.o
>       └── dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970 include
>          └── .r-xr-xr-x root root 1.2 MB Thu Jan  1 01:00:01 1970 cosmopolitan.h
> ```

Unfortunately yes: it's the standard library of cosmopolitan C, all non-trivial cosmopolitan C programs would depend on it.
