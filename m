From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Sat, 21 Oct 2023 11:17:51 +0000
Message-ID: <206472.c1773760056@nixpkgs.nixlore.dev>
In-Reply-To: <206472@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#issuecomment-1773760056
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It runs fine, but these files are marked executable, which i believe they should not:
> 
> ```
> ${decker}/share/doc/decker/examples/decks/dialog.deck
> ${decker}/share/doc/decker/examples/decks/patedit.deck
> ${decker}/share/doc/decker/examples/lilt/life.lil
> ${decker}/share/doc/decker/examples/lilt/mandel.lil
> ${decker}/share/doc/decker/examples/lilt/maze.lil
> ${decker}/share/doc/decker/examples/lilt/podcasts.lil
> ${decker}/share/doc/decker/format.md
> ${decker}/share/doc/decker/images/audio.gif
> ${decker}/share/doc/decker/images/brushes.png
> ${decker}/share/doc/decker/images/cards.gif
> ${decker}/share/doc/decker/images/conprops.gif
> ${decker}/share/doc/decker/images/listener.gif
> ${decker}/share/doc/decker/images/logo.png
> ${decker}/share/doc/decker/images/mover.gif
> ${decker}/share/doc/decker/images/palette.png
> ${decker}/share/doc/decker/images/position.gif
> ${decker}/share/doc/decker/images/protoattrs.gif
> ${decker}/share/doc/decker/images/protoinstances.gif
> ${decker}/share/doc/decker/images/protomargins.gif
> ${decker}/share/doc/decker/images/protoprops.gif
> ${decker}/share/doc/decker/images/protosize.gif
> ${decker}/share/doc/decker/images/protowids.gif
> ${decker}/share/doc/decker/images/sounds.gif
> ${decker}/share/doc/decker/images/wings.gif
> ${decker}/share/doc/decker/lil.md
> ${decker}/share/doc/decker/lilt.md
> ```

I fixed the permissions of the docfiles now. Though, I left `examples/lilt/podcasts.lil` as an executable since it has a shebang on it which I think it's intended to be an executable anyways. Also, I updated the package to only install the HTML files in the documentation instead of bundling both the Markdown and the generated HTML.

> Could you also try to run the `test` target in the Makefile during `checkPhase`?
> 
> ```
> running tests
> no Makefile or custom checkPhase, doing nothing
> ```

My bad, I didn't noticed that it didn't actually checked. With `make test`, there's some additional output now.

```
running tests
running tests against ./c/build/lilt ...
all interpreter tests passed.
all dom tests passed.
all roundtrip tests passed.
```
