From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsNativeComp: nearly half native-compiled eln files for builtin libs are missing
Date: Fri, 02 Dec 2022 06:08:19 +0000
Message-ID: <170426.c1334803817@nixpkgs.nixlore.dev>
In-Reply-To: <170426@nixpkgs.nixlore.dev>
References: <170426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170426#issuecomment-1334803817
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are other side-effects caused by skipping the tarball. This [comment by an emacs maintainer](https://old.reddit.com/r/emacs/comments/b2vv47/running_emacs_without_the_fat/ej3rpsf/?context=1) claims, for example, that bootstrapping is only expected to happen to emacs developers. Part of bootstrapping is converting the Japanese input method dictionaries, and this takes some amount of time. They're in the tarball at `lisp/leim/ja-dic/ja-dic.el`, but are absent in the git checkout.
> 
> That's a good point, I would still rather inflate build times a bit and exercise bootstrapping as a part of our regular build though to completely avoid these types of issues.

I'm hesitant about building things in a way that upstream doesn't expect, unless necessary to adapt for nixpkgs. For a related example, using the repo instead of the tar distribution for Ruby caused a subtle problem where the commit hash was not propagated, which broke the bootsnap gem's cache invalidation (fixed in #161801, by using the tarball). The real question here, I think, is how upstream expects native compilation to be used if their tarball doesn't support it.
