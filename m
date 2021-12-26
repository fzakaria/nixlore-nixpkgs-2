From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Sun, 26 Dec 2021 02:51:00 +0000
Message-ID: <151575.rc775189104@nixpkgs.nixlore.dev>
In-Reply-To: <151575.rc775107622@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev> <151575.rc775107622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#discussion_r775189104
X-GitHub-Login: drperceptron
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

`find /nix/store -name COPYING` shows a convention in line with exactly what you instruct. Changed.

With respect to `README` and HTML documentation, [The Debian package](https://packages.debian.org/bullseye/amd64/tworld/filelist) keeps these files. `find /nix/store -name README` shows plenty of packages that include this file. Although significant inconsistencies exist, it appears the most suitable is the same as your recommendation for `COPYING` above. Changed to this. Keeping unless you insist otherwise.

`find /nix/store -name '*.ico'` shows a consensus for `$out/share/icons`. Changed.
