From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: 2.94 -> 3.00
Date: Sat, 23 May 2020 19:01:59 +0000
Message-ID: <88701.rc429570215@nixpkgs.nixlore.dev>
In-Reply-To: <88701.patch.83018f4fc6c4@nixpkgs.nixlore.dev>
References: <88701@nixpkgs.nixlore.dev> <88701.patch.83018f4fc6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88701#discussion_r429570215
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -1,47 +1,81 @@
> [...]
> +    libevent
> +    zlib
> +    pcre
> +  ]
> +  ++ lib.optionals enableQt [ qt5.qttools qt5.qtbase ]
> +  ++ lib.optionals enableGTK3 [ gnome3.gtk xorg.libpthreadstubs ]
> +  ++ lib.optionals enableSystemd [ systemd ]
> +  ++ lib.optionals stdenv.isLinux [ inotify-tools systemd ]

Now you have `systemd` as a dependency unconditionally (on Linux, at least). It would probably suffice/be better to place an `assert` that only allows `enableSystemd` on Linux.

EDIT: While we're on the topic of asserts, would enabling both GTK and Qt cause problems? If so, that should also be an `assert`, IMO.

```suggestion
  ++ lib.optionals stdenv.isLinux [ inotify-tools ]
```
