From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Allow compiling with libcaca
Date: Sun, 12 Sep 2021 13:18:23 +0000
Message-ID: <137523.rc706836998@nixpkgs.nixlore.dev>
In-Reply-To: <137523.patch.2294dc9c61cc@nixpkgs.nixlore.dev>
References: <137523@nixpkgs.nixlore.dev> <137523.patch.2294dc9c61cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137523#discussion_r706836998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
> @@ -46,7 +48,8 @@ in
>      (if withX then "--with-x" else "--without-x")
>      (if withQt then "--with-qt=qt5" else "--without-qt")
>      (if aquaterm then "--with-aquaterm" else "--without-aquaterm")
> -  ];
> +  ]
> +  ++ lib.optional withCaca "--with-caca";

```suggestion
  ] ++ lib.optional withCaca "--with-caca";
```
