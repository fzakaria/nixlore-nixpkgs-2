From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is broken on nixos-20.09
Date: Sun, 03 Jan 2021 03:21:01 +0000
Message-ID: <108246.c753561883@nixpkgs.nixlore.dev>
In-Reply-To: <108246@nixpkgs.nixlore.dev>
References: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-753561883
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari Sorry you're having trouble with this.

The unwrapped version of `cabal2nix` was introduced in https://github.com/NixOS/nixpkgs/pull/81125 (cc @madjar).

> ```
> builder for '/nix/store/s6dcvlwxbbah99k4kmwcmngrxwimgy2l-cabal2nix-cabal-install.drv' failed with exit code 1; last 2 log lines:
>   installing
>   cabal2nix: nix-prefetch-url: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
> ```

It seems somewhat strange that you'd be getting this error, since you already pulled down the source with `fetchFromGithub`.

Do you have any idea why `cabal2nix` would need to be fetching something else with `nix-prefetch-url`?
