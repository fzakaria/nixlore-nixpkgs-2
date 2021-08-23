From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 22:53:45 +0000
Message-ID: <135345.c904187144@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-904187144
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @prusnak are you sure you're getting a segfault? I can compile ghc, but it gets killed (most likely due to missing signing)
>
> ```
> $ ghc 
> Killed: 9
> ```
>
> I quickly assumed this meant segfault, but only now I realise that SIGSEGV is signal 11, so you are right. It was not a segfault, the process was killed.

Try running `log stream` and running this again, it'll tell you the precise problem (probably something like <https://github.com/NixOS/nixpkgs/issues/132660> or code signing).
