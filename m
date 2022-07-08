From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Fri, 08 Jul 2022 15:29:02 +0000
Message-ID: <144134.c1179116668@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-1179116668
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess if people are already opting into a wrapped RC then clean would be fine to add --clean.

That's my point. The whole (neo)vim configuration code in neovim is too complex. I've tried to introduce new features while remaining backwards compatible but this is getting out of hands. I would like to do is simplify this: find a nice scheme and eventually deprecate some "old ways". Having 2 flags for something this close goes against this goal of simplicity (I think). It's always possible for advanced users to filter flags, generate their own config or create a more advanced vim configurator.

> Is it possible for wrappedRC to be disabled in upstream home-manager? 

that's actually why I introduced the wrapRc boolean. HM writes its config to ~/.config/nvim/init.vim to avoid wrapping since "-u" has some nasty side-effects like disabling exrc.
