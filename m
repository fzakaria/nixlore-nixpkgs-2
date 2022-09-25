From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sun, 25 Sep 2022 11:29:01 +0000
Message-ID: <169447.rc979394304@nixpkgs.nixlore.dev>
In-Reply-To: <169447.rc960332752@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.rc960332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r979394304
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    libqt5pas
> +  ];
> +
> +  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
> +
> +  buildPhase = ''
> +    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi && [ -f pea ]
> +    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_peach.lpi && [ -f peazip ]

Maybe post processes should have a seperate `HOME`? I don't know if they should…
