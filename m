From: "Fuseteam" <Fuseteam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32
Date: Mon, 23 Nov 2020 18:11:08 +0000
Message-ID: <104683.c732334670@nixpkgs.nixlore.dev>
In-Reply-To: <104683@nixpkgs.nixlore.dev>
References: <104683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104683#issuecomment-732334670
X-GitHub-Login: Fuseteam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @maralorn the issue is that i cannot build any packages on armv7 i always run into this error:
```
error: Package ‘ghc-8.8.4’ in /nix/store/6qa9pjalsk76va40b5amagwii3gcxyqj-source/pkgs/development/compilers/ghc/8.8.4.nix:251 is not supported
on ‘armv7l-linux’, refusing to evaluate.

a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
it should be noted that ghc does provide armv binaries
....huh weird why is it pulling ghc 8.8.4
