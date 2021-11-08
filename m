From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: mark broken on darwin < 10.13
Date: Mon, 08 Nov 2021 01:30:54 +0000
Message-ID: <145026.c962737220@nixpkgs.nixlore.dev>
In-Reply-To: <145026@nixpkgs.nixlore.dev>
References: <145026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145026#issuecomment-962737220
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, should have tested before approving:

```
$ nix-build -A handbrake
error: Package ‘handbrake-1.4.2’ in /Users/thiagoko/Projects/nixpkgs/pkgs/applications/video/handbrake/default.nix:219 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

macOS 10.15.
