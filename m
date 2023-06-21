From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trigger-control: init at unstable-2023-06-18
Date: Wed, 21 Jun 2023 12:18:43 +0000
Message-ID: <238758.rc1236907321@nixpkgs.nixlore.dev>
In-Reply-To: <238758.rc1236880879@nixpkgs.nixlore.dev>
References: <238758@nixpkgs.nixlore.dev> <238758.rc1236880879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238758#discussion_r1236907321
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/trigger-control/default.nix b/pkgs/tools/games/trigger-control/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    dbus
> +    libnotify
> +  ] ++ lib.optionals stdenv.isLinux [
> +    libdecor
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace trigger-control.cpp --replace "/usr/share/fonts/" "${dejavu_fonts}/share/fonts/"

The app crash when the font dir is not found:

```
dpi scaling: 1.000000
terminate called after throwing an instance of 'std::filesystem::__cxx11::filesystem_error'
  what():  filesystem error: recursive directory iterator cannot open directory: No such file or directory [/usr/share/fonts/]
zsh: abort (core dumped)  ./result/bin/trigger-control
```

dejavu_fonts is recommended by upstream for better font.
