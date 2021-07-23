From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: refactor to load from GitHub instead of archives
Date: Fri, 23 Jul 2021 22:57:49 +0000
Message-ID: <130958.rc675902178@nixpkgs.nixlore.dev>
In-Reply-To: <130958.patch.33582ac414a8@nixpkgs.nixlore.dev>
References: <130958@nixpkgs.nixlore.dev> <130958.patch.33582ac414a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130958#discussion_r675902178
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -19,14 +19,16 @@ stdenv.mkDerivation rec {
> [...]
> +    rev = "${version}";
> +    sha256 = "1a1hw2jsbwvkdhhxjmq87hz13ivbgvqwks1q3adz14mqgbc64snd";
>    };
> 
>    dontPatchELF = true;
> 
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  nativeBuildInputs = [ pkg-config autoreconfHook perl gperf yacc flex ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook perl gperf bison flex ];
```
ofborg fails because yacc is a alias to bison and aliases are not allowed in nixpkgs
```
  yacc = bison; # moved from top-level 2021-03-1
```
