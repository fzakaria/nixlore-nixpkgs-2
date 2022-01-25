From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Tue, 25 Jan 2022 20:45:02 +0000
Message-ID: <155688.c1021592464@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1021592464
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that simply doing

```nix
pkgs.neovim.overrideAttrs (oldAttrs: rec {
  NIX_LDFLAGS = [ ];
})
```

makes `neovim` compile again on aarch64-darwin.
