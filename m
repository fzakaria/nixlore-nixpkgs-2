From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Sun, 31 Jan 2021 19:29:09 +0000
Message-ID: <109479.c770436601@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-770436601
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @vbgl Which hash do you want me to change to? The one in the PR is the one `nix-prefetch-url --unpack` returns. Isn't that as it should be?
> >
> >
> > This is the correct hash:
> > ```shell
> > $ nix-prefetch-url --unpack https://github.com/coq/coq/archive/V8.13.0.zip
> > unpacking...
> > [8.5 MiB DL]
> > path is '/nix/store/a7h7ym385f3kw62csx2rmy8zghbgmp4b-V8.13.0.zip'
> > 1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifi
> > ```
>
> Yeah, that's the one used in this PR as well.
>
> > > My understanding of the comments above is that there's an issue on darwin, which I can't test or do anything about.
> >
> >
> > The issue on darwin is that `nix-preferch-url` does not work for some zip files... but here the hash is wrong anyway (and I launched GrahamcOfBorg to witness it [here](https://github.com/NixOS/nixpkgs/pull/109479/checks?check_run_id=1802077183).)
>
> Great! Unfortunately not something I can help with. I'm guessing that when the issues on darwin have been resolved, this PR can simply be merged.

No we cannot merge have a look at [this](https://github.com/NixOS/nixpkgs/pull/109479/checks?check_run_id=1802077183) please: the CI fails on this PR.
Sorry I got confused (again!) I cannot wrap my head around this problem...
The correct hash seems to be `0sjbqmz6qcvnz0hv87xha80qbhvmmyd675wyc5z4rgr34j2l1ymd`...

There is a discrepancy between the output of `nix-prefetch-url` and the behaviour of `fetchzip`:
```bash
$ nix-build -E '(import <nixpkgs> {}).fetchzip {url = "https://github.com/coq/coq/archive/V8.13.0.zip"; sha256="1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifi"; }'
```
EDIT: Now I narrowed it down, I will submit an issue...
