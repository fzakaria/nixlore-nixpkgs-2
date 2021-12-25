From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Sat, 25 Dec 2021 04:58:59 +0000
Message-ID: <151575.rc775107622@nixpkgs.nixlore.dev>
In-Reply-To: <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev> <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#discussion_r775107622
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tworld2/default.nix b/pkgs/games/tworld2/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "sharedir=${placeholder "out"}/share"
> +    "mandir=${placeholder "out"}/share/man/en"
> +  ];
> +
> +  postInstall = ''
> +    cp COPYING README $out
> +    mkdir $out/share/doc
> +    cp docs/tworld2.html tworld.ico tworld2.ico $out/share/doc

Including the README & ico files doesn't make much sense IMO, other distros prolly don't include them either (haven't checked though).
The LICENSE/COPYING, if you want to install it, usually goes somewhere like `share/doc/<pkgname>/COPYING` or `share/<pkgname>/COPYING`. tworld2.html should go there too.
