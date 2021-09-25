From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Sat, 25 Sep 2021 06:14:59 +0000
Message-ID: <139334.c927018385@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-927018385
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     bash: nixpkgs: No such file or directory

That might be due to `NIX_PATH` not set properly. For your setup I'd use:
```
export NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz"
```
Note that `nix-env` without `-f<nixpkgs>` uses `~/.nix-defexpr` regardless of `$NIX_PATH`.

> I cannot use the LimeSDR sink/source directly under there

If you install `gnuradio` with the `--expr` command, what does the `Block paths:` message says when you launch it?
