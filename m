From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dorion: init at 1.0.1
Date: Sat, 02 Sep 2023 13:22:55 +0000
Message-ID: <252627.c1703833006@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627#issuecomment-1703833006
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicating my comment from matrix about it here:

1. Their "portable" build from release doesn't work (at least on linux), inject fails with the same error even on a fresh debian VM:
`Failed to read preinject JS in local dir: No such file or directory (os error 2)`
Meaning loading resources just doesn't work with their relative path, not sure if it somehow broke in some version or it never worked at all and just nobody ever tested it.
2. It seems to be because of how tauri determines resources dir:
https://github.com/tauri-apps/tauri/blob/v1.0.5/core/tauri-utils/src/platform.rs#L146-L151
If there's no `APPDIR` env var set (which seems to only work for appimages), or path doesn't end with `target/{debug,release}` or `/data/usr/bin` it just tries to load resources from `/usr/lib/$package_name`.
If you test out by copying needed files into `/usr/lib/dorion` on NixOS it doesn't show error about preinject (thought as I never used the app before not sure if it works correctly, but it showed some extra title bar with "Dorion" and buttons).
3. Solutions would probably be to either wrap it in `buildFHSUserEnv` or somehow hack around one of the conditions for tauri to pick up new path for resources (either path would end with target or data) and then symlink it into needed place in /bin (iirc there's something similar in how firefox is built).

Currently this seems to work by building from `deb` (could probably do the same from portable):
https://gist.github.com/ghpzin/60896bb566584a13bfdf81d80d33f047

Thought it's quite ugly in file structure (could make it better with different symlinks, just need to keep `/data/usr/bin` and `/data/usr/lib/dorion` for path endings):
```
├── bin
│   └── dorion
├── share
│   ├── applications
│   └── icons
└── usr
    └── lib
        └── dorion
            └── data
                └── usr
                    ├── bin
                    │   └── dorion
                    └── lib
                        └── dorion
                            ├── html
                            ├── icons
                            └── injection
```
