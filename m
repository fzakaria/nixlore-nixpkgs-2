From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Tue, 06 Oct 2020 22:12:58 +0000
Message-ID: <97407.c704580986@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-704580986
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @angerman, I was testing out an aarch64 machine with my desktop setup (specifically xmonad) around when this issue came up and noticed that I could not actually build locally up to xmonad despite it being in the cache.. I am able to get from bootstrap -> xmonad itself using the workaround to prevent patchelf from moving the start of the section. Slight additions to xmonad like using xmonad-contrib or setting the configuration seem to hit 2 of the problems you describe (the first by an intentional test and the other by not finding opt in the path).

I think it's generally good to have something bootstrapping to be able to continue testing related things, but I am using a rock64 which is supposed to be experimental at this point anyway. I'm slowly testing a cleanup of that hack so the option to use it will be exist, but I would naturally be thrilled if (c) native code gen is ready soon.
