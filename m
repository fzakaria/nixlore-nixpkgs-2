From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvpaper: init at 1.2.1
Date: Tue, 09 Aug 2022 12:02:24 +0000
Message-ID: <185745.rc941252697@nixpkgs.nixlore.dev>
In-Reply-To: <185745.patch.984fc1a18ba8@nixpkgs.nixlore.dev>
References: <185745@nixpkgs.nixlore.dev> <185745.patch.984fc1a18ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185745#discussion_r941252697
X-GitHub-Login: thiagokokada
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

```suggestion
    nativeBuildInputs = [ installShellFiles ];

    installManPage ../mpvpaper.man
```

You may or may not need to rename `mpvpaper.man` to `mpvpaper.1` first.
