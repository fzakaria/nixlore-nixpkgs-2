From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Sun, 25 Jul 2021 04:04:35 +0000
Message-ID: <131416.c886143527@nixpkgs.nixlore.dev>
In-Reply-To: <131416@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#issuecomment-886143527
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kreyren test with

```nix
  disabledModules = [
    "services/x11/xserver.nix" 
  ];

  imports =
    let
      pkgsArtturin = let 
				# change REV to the newest commit or after a force push
				REV = "97e53bd3e794fe1d24759953d82e4acee2d501f9";
				in builtins.fetchTarball {
       	url = "https://github.com/Artturin/nixpkgs/archive/${REV}.tar.gz";
      };
    in
    [
      (import "${pkgsArtturin}/nixos/modules/services/x11/xserver.nix")
    ];
```
