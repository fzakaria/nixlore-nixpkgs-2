From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Tue, 26 Dec 2023 22:34:48 +0000
Message-ID: <254409.rc1436633920@nixpkgs.nixlore.dev>
In-Reply-To: <254409.patch.2e2671126e2e@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.patch.2e2671126e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1436633920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -28,9 +47,62 @@ stdenv.mkDerivation rec {
> [...]
> +        gnugrep
> +        gnused
> +        gnutar
> +        iconv
> +        procps
> +        ncurses
> +        locale
> +      ];

```suggestion
      ] ++ lib.optional stdenv.isDarwin [
        locale
      ];
```

I tested the new commit on my system and got the following diff

```
locale-glibc: ∅ → 2.38-27
```

which means locale is otherwise not used on my system. I think this is something darwin specific.

If there is still something missing after that, we should ask in the darwin channel for help.
