From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/stdenv/meta.chapter.md: document meta.badPlatforms
Date: Mon, 24 Apr 2023 05:24:55 +0000
Message-ID: <225276.rc1174787703@nixpkgs.nixlore.dev>
In-Reply-To: <225276.rc1166078941@nixpkgs.nixlore.dev>
References: <225276@nixpkgs.nixlore.dev> <225276.rc1166078941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225276#discussion_r1174787703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -86,6 +86,17 @@ meta.platforms = lib.platforms.linux;
>  
>  Attribute Set `lib.platforms` defines [various common lists](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix) of platforms types.
>  
> +### `badPlatforms` {#var-meta-badPlatforms}
> +
> +The list of Nix platform types on which the package is known not to be buildable.  Hydra will never create prebuilt binaries for these platform types, even if they are in `meta.platforms`.  In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.  For example, a package which requires dynamic linking and cannot be linked statically could use this:

2b6de0562a4499a053e212ae062c10de96d4854c
