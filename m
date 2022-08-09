From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvpaper: init at 1.2.1
Date: Tue, 09 Aug 2022 20:48:52 +0000
Message-ID: <185745.rc941789386@nixpkgs.nixlore.dev>
In-Reply-To: <185745.rc941252697@nixpkgs.nixlore.dev>
References: <185745@nixpkgs.nixlore.dev> <185745.rc941252697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185745#discussion_r941789386
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/mpvpaper/default.nix b/pkgs/tools/wayland/mpvpaper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    mpv
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/mpvpaper \
> +      --prefix PATH : ${lib.makeBinPath [ mpv ]}
> +
> +    install -Dm644 ../mpvpaper.man $out/share/man/man1/mpvpaper.1

I tried the suggested change here and it doesn't work, I will try to look for some examples of its usage.
