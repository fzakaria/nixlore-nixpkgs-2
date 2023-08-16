From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Wed, 16 Aug 2023 18:13:44 +0000
Message-ID: <169447.rc1296272834@nixpkgs.nixlore.dev>
In-Reply-To: <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r1296272834
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ];
> +
> +  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
> +
> +  buildPhase = ''
> +    cd dev
> +    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi && [ -f pea ]
> +    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_peach.lpi && [ -f peazip ]

```suggestion
    export HOME=$(mktemp -d)
    cd dev
    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi && [ -f pea ]
    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_peach.lpi && [ -f peazip ]
```
