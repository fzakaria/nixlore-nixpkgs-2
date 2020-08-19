From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blink causes error with nix-env --upgrade
Date: Wed, 19 Aug 2020 20:24:55 +0000
Message-ID: <95764.c676656710@nixpkgs.nixlore.dev>
In-Reply-To: <95764@nixpkgs.nixlore.dev>
References: <95764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95764#issuecomment-676656710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`blink` on master is broken:

```
$ nix-build -A blink
error: Package ‘python2.7-python-otr-1.2.0’ in /home/jon/projects/nixpkgs/pkgs/development/python-modules/python-otr/default.nix:26 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```

Although the expression looks like it should work if the package used python3
