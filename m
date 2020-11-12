From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] pythonPackages.py-multihash: 0.2.3 -> 1.0.0
Date: Thu, 12 Nov 2020 00:05:14 +0000
Message-ID: <103468.r528642602@nixpkgs.nixlore.dev>
In-Reply-To: <103468@nixpkgs.nixlore.dev>
References: <103468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103468#pullrequestreview-528642602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the "broken = true;" also needs to be removed:
```
$ nix-build -A python3Packages.py-multihash
error: Package ‘python3.8-py-multihash-0.2.3’ in /home/jon/projects/nixpkgs/pkgs/development/python-modules/py-multihash/default.nix:45 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
