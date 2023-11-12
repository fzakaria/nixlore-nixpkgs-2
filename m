From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Sun, 12 Nov 2023 14:28:50 +0000
Message-ID: <237972.rc1390422784@nixpkgs.nixlore.dev>
In-Reply-To: <237972.patch.2a3cdc36ef6f@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.patch.2a3cdc36ef6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1390422784
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windows10-icons/package.nix b/pkgs/by-name/wi/windows10-icons/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    install -Dm644 $(find . -type f -maxdepth 1) -t $out/share/icons/windows10
> +    for dir in $(find . -type d -maxdepth 1)
> +      do install -d $dir $out/share/icons/windows10/$dir
> +    done
> +  '';

Have you tested your derivation?
It looks like its output does not contain even a single icon:

```
❯ tree result
result
└── share
    └── icons
        └── windows10
            ├── 128x128
            ├── 16x16
            ├── 22x22
            ├── 24x24
            ├── 256x256
            ├── 32x32
            ├── 48x48
            ├── 512x512
            ├── 8x8
            ├── index.theme
            ├── README.md
            └── scalable

14 directories, 2 files
```
