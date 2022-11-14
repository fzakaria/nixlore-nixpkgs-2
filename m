From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux: build with utempter
Date: Mon, 14 Nov 2022 13:37:50 +0000
Message-ID: <201183.c1313725689@nixpkgs.nixlore.dev>
In-Reply-To: <201183@nixpkgs.nixlore.dev>
References: <201183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201183#issuecomment-1313725689
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to test

```nix
    disabledModules = [
      "programs/tmux.nix"
    ];

    imports =
      let
        pkgsArtturin = builtins.fetchTarball {
          url = "https://github.com/Artturin/nixpkgs/archive/2af809015a65810571e7e8d8541b4ca7ba25b8d4.tar.gz";
        };
      in
      [
        (import "${pkgsArtturin}/nixos/modules/programs/tmux.nix")

      ];


  nixpkgs.overlays =
    let
      pkgsArtturin = builtins.fetchTarball {
        url = "https://github.com/Artturin/nixpkgs/archive/2af809015a65810571e7e8d8541b4ca7ba25b8d4.tar.gz";
      };
    in
    [
      (self: super: {
        artturin = import pkgsArtturin { overlays = []; config = super.config; };
        tmux = self.artturin.tmux;
        libutempter = self.artturin.libutempter;
      })
    ];
```
