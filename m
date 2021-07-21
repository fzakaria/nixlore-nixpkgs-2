From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: enable pie
Date: Wed, 21 Jul 2021 00:47:40 +0000
Message-ID: <124188.rc673583902@nixpkgs.nixlore.dev>
In-Reply-To: <124188.rc637626842@nixpkgs.nixlore.dev>
References: <124188@nixpkgs.nixlore.dev> <124188.rc637626842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124188#discussion_r673583902
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -33,6 +33,8 @@ let
>        inherit sha256;
>      };
>  
> +    hardeningEnable = [ "pie" ];

AFAICT this isn't a darwin but an LLVM problem. Trying to build postgres on Linux with LLVM fails during configuring like this:
```
checking for __builtin_bswap16... yes
checking for __builtin_bswap32... yes
checking for __builtin_bswap64... yes
checking for __builtin_clz... yes
checking for __builtin_ctz... yes
checking for __builtin_popcount... yes
checking for _LARGEFILE_SOURCE value needed for large files... no
checking how cc reports undeclared, standard C functions... configure: error: in `/build/postgresql-13.3':
configure: error: cannot detect from compiler exit status or warnings
See `config.log' for more details
builder for '/nix/store/bg5yp1lc6kfyd0pnvmb369a2q9mh3wvx-postgresql-13.3.drv' failed with exit code 1
```

Overriding `hardeningEnable` to `[]` makes it build again.
