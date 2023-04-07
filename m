From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Fri, 07 Apr 2023 17:23:14 +0000
Message-ID: <214952.c1500484810@nixpkgs.nixlore.dev>
In-Reply-To: <214952@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#issuecomment-1500484810
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight how about now? I tested and it still seems to work.

```console
$ nix repl
Welcome to Nix 2.14.1. Type :? for help.

nix-repl> nixpkgs = builtins.getFlake (builtins.toString ./.)

nix-repl> pkgs = nixpkgs.legacyPackages.x86_64-linux

nix-repl> marp-cli = pkgs.mkYarnPackage { pname = "marp-cli"; version = "2.4.0"; src = pkgs.fetchFromGitHub { owner = "marp-team"; repo = "marp-cli"; rev = "v2.4.0"; sha256 = "vZ1EKjuicFxkzcT/akV3U7+1adhMkJUgC3mALsAw/WM="; }; }

nix-repl> :b marp-cli

This derivation produced the following outputs:
  out -> /nix/store/acszdx7jxpvq693w1p5lklbazni7d0bs-marp-team-marp-cli-2.4.0
```
