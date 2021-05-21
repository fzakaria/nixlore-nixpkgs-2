From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: support cross-compilation by disabling introspection and vala
Date: Fri, 21 May 2021 22:37:29 +0000
Message-ID: <123936.rc637272429@nixpkgs.nixlore.dev>
In-Reply-To: <123936.patch.05aa68850cc5@nixpkgs.nixlore.dev>
References: <123936@nixpkgs.nixlore.dev> <123936.patch.05aa68850cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123936#discussion_r637272429
X-GitHub-Login: jtojnar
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

This file already switched to the clean style so could you please preserve it?

```suggestion
  ] ++ lib.optionals withIntrospection [
    gobject-introspection
  ] ++ lib.optionals withVala [
    vala
  ];
```
