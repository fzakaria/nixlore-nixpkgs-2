From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools.debClosureGenerator: Fix non-determinism in dependency graph
Date: Wed, 30 Dec 2020 19:52:22 +0000
Message-ID: <107958.c752738462@nixpkgs.nixlore.dev>
In-Reply-To: <107958@nixpkgs.nixlore.dev>
References: <107958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107958#issuecomment-752738462
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```shell
> > nix-instantiate -E '(import <nixpkgs> {}).vmTools.diskImageFuns.ubuntu1804x86_64 {}'
> > nix-store --delete /nix/store/*ubuntu-18.04-bionic-amd64.nix
> > ```
>
> I've run those commands 3 times and the output is deterministic for me. Am I missing something?

@SuperSandro2000: Well, yes; you're missing my nice demo :)

More seriously: I have tried in multiple (Linux-based) environments, and have never seen the same `/nix/store/*-ubuntu-18.04-bionic-amd64.drv` three times in a row.  That being said, it's a possibility: I sometimes see repeats, too, and the number of combinations doesn't seem to be very high.

I just ran it 10 times; here is what I am seeing (NixOS, sandboxed):
```
/nix/store/2mxm76g659d0pb4w1vdypg90592nd4my-ubuntu-18.04-bionic-amd64.drv
/nix/store/njfg4qapz840szplbbr4wkxh0wnzl28f-ubuntu-18.04-bionic-amd64.drv
/nix/store/njfg4qapz840szplbbr4wkxh0wnzl28f-ubuntu-18.04-bionic-amd64.drv
/nix/store/0v06kxjl0a2za5k7258fp24gkmfqgfpg-ubuntu-18.04-bionic-amd64.drv
/nix/store/0v06kxjl0a2za5k7258fp24gkmfqgfpg-ubuntu-18.04-bionic-amd64.drv
/nix/store/njfg4qapz840szplbbr4wkxh0wnzl28f-ubuntu-18.04-bionic-amd64.drv
/nix/store/2mxm76g659d0pb4w1vdypg90592nd4my-ubuntu-18.04-bionic-amd64.drv
/nix/store/0v06kxjl0a2za5k7258fp24gkmfqgfpg-ubuntu-18.04-bionic-amd64.drv
/nix/store/2mxm76g659d0pb4w1vdypg90592nd4my-ubuntu-18.04-bionic-amd64.drv
/nix/store/2mxm76g659d0pb4w1vdypg90592nd4my-ubuntu-18.04-bionic-amd64.drv
```
I also see the same kind of thing on a RHEL7 box (single-user installation).
