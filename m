From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua_5_4: fix eval
Date: Sat, 15 May 2021 10:43:17 +0000
Message-ID: <123088.rc632929368@nixpkgs.nixlore.dev>
In-Reply-To: <123088.patch.15496ff441ba@nixpkgs.nixlore.dev>
References: <123088@nixpkgs.nixlore.dev> <123088.patch.15496ff441ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123088#discussion_r632929368
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
> @@ -6,11 +6,7 @@ rec {
> [...]
>      hash = "0ksj5zpj74n0jkamy3di1p6l10v4gjnd2zjnb453qc6px6bhsmqi";
>  
> -    patches = if stdenv.isDarwin then [ ./5.4.darwin.patch ] else [
> -      # build lua as a shared library as well, MIT-licensed from
> -      # https://github.com/archlinux/svntogit-packages/tree/packages/lua/trunk
> -      ./liblua.so.patch
> -    ];
> +    patches = optional stdenv.isDarwin ./5.4.darwin.patch;

I don't believe `optional` is in scope here?

```suggestion
    patches = lib.optional stdenv.isDarwin ./5.4.darwin.patch;
```
