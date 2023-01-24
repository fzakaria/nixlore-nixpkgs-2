From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 19:32:45 +0000
Message-ID: <212460.c1402483810@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402483810
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to already build fine? Have you tested on the latest nixos-unstable?

Checked in master branch.
The `murmur` dependencies include the `qttools` package, but it is not used directly:
```
nix show-derivation -f ./default.nix murmur
...
"nativeBuildInputs": "/nix/store/j0mq22m4pkizxxpi98x1bbjd3nf7mzfs-cmake-3.24.3 /nix/store/5cip8xpjb9g10nwyzyslxpck3anc4r4h-pkg-config-wrapper-0.29.2 /nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9 /nix/store/8pqhafkn9wh8rqwlw8a0zqiswsxpv941-hook /nix/store/apb89vb082a80pgkr2495xdhd73bvq8s-qttools-5.15.8-dev",
...
```

> (just to set the flag)

Add `config.fonts.fontconfig.enable = true` ? From is already present in the `environment.noXlibs`.
