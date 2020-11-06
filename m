From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python-miio: fix
Date: Fri, 06 Nov 2020 23:01:05 +0000
Message-ID: <102210.c723337685@nixpkgs.nixlore.dev>
In-Reply-To: <102210@nixpkgs.nixlore.dev>
References: <102210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102210#issuecomment-723337685
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please rebase on the latest `release-20.09`, and remove the "broken = true;"

```
$ nix-build -A python3Packages.python-miio
error: Package ‘python3.8-python-miio-0.5.3’ in /home/jon/projects/nixpkgs/pkgs/development/python-modules/python-miio/default.nix:34 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
