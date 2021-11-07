From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 00:10:10 +0000
Message-ID: <144949.rc744182714@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744182714
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aumix/default.nix b/pkgs/applications/audio/aumix/default.nix
> @@ -1,19 +1,26 @@
> [...]
> -    url = "http://www.jpj.net/~trevor/aumix/releases/${name}.tar.bz2";
> +    url = "http://www.jpj.net/~trevor/aumix/releases/aumix-${version}.tar.bz2";
>      sha256 = "0a8fwyxnc5qdxff8sl2sfsbnvgh6pkij4yafiln0fxgg6bal7knj";
>    };
>  
>    buildInputs = [ gettext ncurses ]
> -    ++ (if gtkGUI then [pkg-config gtk2] else []);
> +    ++ (if gtkGUI then [ pkg-config gtk2 ] else [ ]);

```suggestion
    ++ lib.optionals gtkGUI [ pkg-config gtk2 ];
```
