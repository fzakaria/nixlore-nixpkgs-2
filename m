From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 19:42:34 +0000
Message-ID: <208752.rc1064192756@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064134169@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064134169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064192756
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> +    qtwayland
> +    qtwebsockets
> +    qtx11extras
> +    qtxmlpatterns
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/${appname} $out/bin/${pname}

We can't have that. Since macOS uses a case-insensitive file system you cannot have `$out/bin/QOwnNotes` and `$out/bin/qownnotes`.

Linux users are typically used to lowercase binaries, so IMO it makes absolute sense to have a symlink, as I've been using QOwnNotes for quite some time and have often needed my ZSH autocomplete to tell me, that `qownnotes` should be `QOwnNotes` when trying to launch it from the terminal.

The proposed solution means that we have `$out/bin/QOwnNotes` and `$out/bin/qownnotes` on Linux and  the `$out/bin/qownnotes` wrapper on macOS to call it from the terminal.

The application itself would still be QOwnNotes on macOS, so in Spotlight, Alfred etc. it would show up like that.
