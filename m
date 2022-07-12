From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: support for custom wrapperArgs
Date: Tue, 12 Jul 2022 07:00:40 +0000
Message-ID: <180321.c1181391653@nixpkgs.nixlore.dev>
In-Reply-To: <180321@nixpkgs.nixlore.dev>
References: <180321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180321#issuecomment-1181391653
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback @teto. That's a good point, it turns out, you can already do that using the existing derivation:

```nix
environment.systemPackages = with pkgs;
  let
    myneovim = (wrapNeovimUnstable neovim-unwrapped {
      wrapRc = false;
      inherit wrapperArgs;
    });
  in
  [
    myneovim
    (neovim-qt.override { neovim = myneovim; })
  ];
```

So I guess the cleanest solution is to ensure that my custom wrapped neovim ends up being _the_ `neovim` derivation in the resulting pkgs (e.g. via overlay). Then there is no need to override.

I guess there is nothing left to do here and this MR can actually be closed.
