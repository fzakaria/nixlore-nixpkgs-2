From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Sun, 06 Nov 2022 23:37:35 +0000
Message-ID: <199912.c1304927642@nixpkgs.nixlore.dev>
In-Reply-To: <199912@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#issuecomment-1304927642
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still a issue with the self splicing in `overrides.nix`

```nix
  xcursorthemes = super.xcursorthemes.overrideAttrs (attrs: {
    nativeBuildInputs = attrs.nativeBuildInputs ++ [ self.xcursorgen ];
    buildInputs = attrs.buildInputs ++ [ self.xorgproto ];
    configureFlags = [ "--with-cursordir=$(out)/share/icons" ];
  });
```

```
nativeBuildInputs = attrs.nativeBuildInputs ++ [ self.xcursorgen ];
```

```

nix-repl> pkgsCross.aarch64-multiplatform.xorg.xcursorthemes.nativeBuildInputs
[ «derivation /nix/store/qpmjw2z72k8v9gr3g666sdprijdkd7ph-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2.drv» «derivation /nix/store/pvfhi0dhr2g78cpgrc854l1jzzm41783-xcursorgen-aarch64-unknown-linux-gnu-1.0.7.drv» ]
```
