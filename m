From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] A plethora of ST forks!
Date: Sun, 05 Sep 2021 19:23:53 +0000
Message-ID: <136744.rc702466188@nixpkgs.nixlore.dev>
In-Reply-To: <136744@nixpkgs.nixlore.dev>
References: <136744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136744#discussion_r702466188
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/st/lukesmithxyz-st.nix b/pkgs/applications/terminal-emulators/st/lukesmithxyz-st.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libX11
> +    libXext
> +    libXft
> +    ncurses
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|.*git submodule.*||' Makefile

Please apply a patch, not just run an `sed` command. These tend to rot over time.
