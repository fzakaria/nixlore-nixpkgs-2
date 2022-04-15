From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: integrate macport into generic drv
Date: Fri, 15 Apr 2022 18:04:25 +0000
Message-ID: <155360.c1100267451@nixpkgs.nixlore.dev>
In-Reply-To: <155360@nixpkgs.nixlore.dev>
References: <155360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155360#issuecomment-1100267451
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> huge size of this patch

It's not very big IMO. In fact, it removes more code than it adds.

> A whole source input, a set of patches

It's one or the other.

> a set of MacOS-only libraries

Many were already present for the upstream NS port of emacs which is different from the macport.

> All of It makes difficult to read and understand the expression.

I disagree. It's trivial to ignore everything guarded behind things like `withMacport` and it isn't really all that much here. The emacs drv is simply a pretty complex thing all-together because emacs itself is a complex piece of software. Nothing wrong with that.

***

The problem with keeping the macport separated is that most of the drv is the same as regular emacs. The only difference would be that you wouldn't have to cater towards Linux toolkits in the macport drv and vice versa.

As macport is being developed with a 28.1 base now, integrating native-comp would mean maintaining even more duplicate code.
