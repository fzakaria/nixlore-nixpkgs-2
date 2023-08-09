From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Wed, 09 Aug 2023 03:07:18 +0000
Message-ID: <233892.rc1287881116@nixpkgs.nixlore.dev>
In-Reply-To: <233892.rc1285128127@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev> <233892.rc1285128127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1287881116
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-ev/default.nix b/pkgs/development/libraries/hare-ev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hare
> +  ];
> +
> +  preConfigure = ''
> +    export HARECACHE=$(mktemp -d)
> +  '';
> +
> +  installFlags = [ "PREFIX=" "DESTDIR=$(out)" ];

updated the PR to use `installFlags = [ "PREFIX=$(out)" ];`, which seems to be the preferred approach?

for reference the project uses a [custom Makefile](https://git.sr.ht/~stacyharper/bonsai/tree/f19084d23246f14c04c69c0f7ceda48d419a4063/item/Makefile#L29) -- no autotools. `PREFIX` and `DESTDIR` are used only in the Makefile, and don't appear anywhere in the code so probably not relevant to the program's runtime:
```Makefile
install:
        mkdir -p $(DESTDIR)$(PREFIX)/bin
        install -m755 bonsaid $(DESTDIR)$(PREFIX)/bin
        install -m755 bonsaictl $(DESTDIR)$(PREFIX)/bin
```
