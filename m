From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Fri, 16 Aug 2024 14:58:21 +0000
Message-ID: <222407.rc1719964391@nixpkgs.nixlore.dev>
In-Reply-To: <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev> <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#discussion_r1719964391
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -98,9 +103,16 @@ stdenv.mkDerivation ({
> [...]
> +    autoconf
> +    makeWrapper
> +    libxml2
> +  ]
> +    ++ optional hipeSupport gnum4;
>  
> -  buildInputs = [ ncurses opensslPackage ]
> +  depsBuildBuild = [ perl libxslt ] ++ optional isCross pkgsBuildBuild.beam_minimal.interpreters.erlang;

```suggestion
  depsBuildBuild = [ perl libxslt ]
    ++ lib.optionals isCross [ pkgsBuildBuild.beam_minimal.interpreters.erlang ];
```

Currently `optional` (without `s`) is discouraged. Also, `optionals` allow for multiple dependencies. But then, I know it's a single dependency and `optional` just works for that. The recommendation is to use `lib.optionals` every time, even for single items.

CC @drupol
