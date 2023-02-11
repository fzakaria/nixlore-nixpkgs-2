From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages: Improve unsupported throws
Date: Sat, 11 Feb 2023 15:47:25 +0000
Message-ID: <215721.c1426804703@nixpkgs.nixlore.dev>
In-Reply-To: <215721@nixpkgs.nixlore.dev>
References: <215721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215721#issuecomment-1426804703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because only hydra cares for that attribute and when you try to build a package where your system is not part of `meta.platforms` you'll get an evaluation error for the `src`. Not sure if that is better?

```
❯ nix-build --system aarch64-linux -A tts
error: attribute 'aarch64-linux-310' missing

       at /home/hexa/git/nixos/master/pkgs/development/python-modules/torch/bin.nix:34:18:

           33|
           34|   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}";
             |                  ^
           35|
⚠︎ Exited with 1 errors reported by nix at 16:47:00 after 0s
```
