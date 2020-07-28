From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix channels do not work the first time for a new user account
Date: Tue, 28 Jul 2020 13:50:41 +0000
Message-ID: <94078.c665052400@nixpkgs.nixlore.dev>
In-Reply-To: <94078@nixpkgs.nixlore.dev>
References: <94078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94078#issuecomment-665052400
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by this conditional in nixos/modules/services/misc/nix-daemon.nix:
```
        if [ -e "$HOME/.nix-defexpr/channels" ]; then
          export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"
        fi
```

I'll move this issue to the nixpkgs repo.
