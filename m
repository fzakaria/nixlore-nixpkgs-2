From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU Screen + Sshd Artifacts
Date: Thu, 01 Sep 2022 16:29:51 +0000
Message-ID: <187597.c1234514553@nixpkgs.nixlore.dev>
In-Reply-To: <187597@nixpkgs.nixlore.dev>
References: <187597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187597#issuecomment-1234514553
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try this overlay

```nix
  nixpkgs.overlays = [
    (self: super: {
      screen = super.screen.overrideAttrs (oldAttrs: rec {
        configureFlags = oldAttrs.configureFlags ++ [ "--enable-rxvt_osc" ];
      });
    })
  ];
```
