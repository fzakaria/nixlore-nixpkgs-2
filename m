From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: support cross-compilation by disabling introspection and vala
Date: Fri, 21 May 2021 22:53:22 +0000
Message-ID: <123936.rc637283531@nixpkgs.nixlore.dev>
In-Reply-To: <123936.rc637272429@nixpkgs.nixlore.dev>
References: <123936@nixpkgs.nixlore.dev> <123936.rc637272429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123936#discussion_r637283531
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -23,11 +25,11 @@ stdenv.mkDerivation rec {
> [...]
> -    gobject-introspection
>      meson
>      ninja
> -    vala
> -  ];
> +    glib
> +  ] ++ lib.optional withIntrospection gobject-introspection
> +    ++ lib.optional withVala vala;

I didn't know this was considered the 'clean style', but thanks for pointing out that that's preferred. I like it better too.
