From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Sat, 10 Sep 2022 19:04:33 +0000
Message-ID: <190380.rc967691473@nixpkgs.nixlore.dev>
In-Reply-To: <190380.rc967536254@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev> <190380.rc967536254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#discussion_r967691473
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/miniplayer/default.nix b/pkgs/applications/audio/miniplayer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    colorthief
> +    ffmpeg-python
> +    mpd2
> +    pillow
> +    pixcat
> +    requests
> +    ueberzug
> +  ];

This package doesn't expose any modules. It's basically a single file Python executable.
```
[azahi@melian:~/src/nixpkgs]$ nix build -L .#miniplayer

[azahi@melian:~/src/nixpkgs]$ tree ./result
./result
├── bin
│   └── miniplayer
├── lib
│   └── python3.9
│       └── site-packages
│           └── miniplayer-1.7.0.dist-info
│               ├── INSTALLER
│               ├── LICENSE
│               ├── METADATA
│               ├── RECORD
│               ├── REQUESTED
│               ├── WHEEL
│               ├── direct_url.json
│               └── top_level.txt
└── nix-support
    └── propagated-build-inputs

6 directories, 10 files

```
