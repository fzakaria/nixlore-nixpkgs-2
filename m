From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to import pandas when using `nix run`
Date: Mon, 08 Jun 2020 16:10:17 +0000
Message-ID: <89811.c640725521@nixpkgs.nixlore.dev>
In-Reply-To: <89811@nixpkgs.nixlore.dev>
References: <89811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89811#issuecomment-640725521
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, and `PYTHONPATH` is exported in `nix-shell` because `nix-shell` executes setup hooks because it imitates the build environment.

If you want to work with `nix run` you could use e.g.
```
$ nix run -f channel:nixos-20.03  "(import ./. {}).python3.withPackages(ps: with ps; [ pandas ])"
```
