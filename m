From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make rc shell compile with a line editing library by default.
Date: Sun, 20 Aug 2023 00:58:36 +0000
Message-ID: <250257.rc1299284679@nixpkgs.nixlore.dev>
In-Reply-To: <250257.patch.a06b48a02944@nixpkgs.nixlore.dev>
References: <250257@nixpkgs.nixlore.dev> <250257.patch.a06b48a02944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250257#discussion_r1299284679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
> @@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "PREFIX=${placeholder "out"}"
>      "MANPREFIX=${placeholder "man"}/share/man"
>      "CPPFLAGS=\"-DSIGCLD=SIGCHLD\""
> +  ++ lib.optionals readlineSupport [
> +    "EDIT=readline"
>    ];

```suggestion
  ] ++ lib.optionals readlineSupport [
    "EDIT=readline"
  ];
```
