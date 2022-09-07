From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: 1.7.0 -> 1.7.2
Date: Wed, 07 Sep 2022 00:14:48 +0000
Message-ID: <190046.rc964273089@nixpkgs.nixlore.dev>
In-Reply-To: <190046.rc964191704@nixpkgs.nixlore.dev>
References: <190046@nixpkgs.nixlore.dev> <190046.rc964191704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190046#discussion_r964273089
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -6,19 +6,37 @@
> [...]
> +        harfbuzz
> +        gdk-pixbuf
> +        atk
> +      ])}:${lib.makeSearchPathOutput "out"
> +      "lib/girepository-1.0" ([
> +        poppler_gi
> +      ])}"
> +  ];

> You are sure we do not need to add the other packages to buildInputs? If yes then please remove them from inputs again.

It seems to be working fine on my machine without adding the other packages to buildInputs, although this does seem to contradict with some of the errors we were getting earlier while making up the `makeWrapperArgs`. Running `nix why-depends` does seem to show them as dependencies though, so I suspect that this is why gobject-introspection can still pick them up

(e.g. for atk)
```
/nix/store/976jflnzg5ias7l0r91z4m70w645d6lg-pympress-1.7.2
├───/nix/store/gnqjdvvy484fnhrj4cfwkq9mamkgf6mp-atk-2.38.0
└───/nix/store/2bs64xwzj41afvk5h7hzma6dp0sx83sx-gtk+3-3.24.34
    ├───/nix/store/gnqjdvvy484fnhrj4cfwkq9mamkgf6mp-atk-2.38.0
    └───/nix/store/6vz3f3wzvcbq1p9z6lvl0znispi7xz00-at-spi2-atk-2.38.0
        └───/nix/store/gnqjdvvy484fnhrj4cfwkq9mamkgf6mp-atk-2.38.0```
