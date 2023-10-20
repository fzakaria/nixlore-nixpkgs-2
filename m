From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Fri, 20 Oct 2023 21:00:00 +0000
Message-ID: <206472.r1690895822@nixpkgs.nixlore.dev>
In-Reply-To: <206472@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#pullrequestreview-1690895822
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking good!

Result of `nixpkgs-review pr 206472` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- decker

It runs fine, but these files are marked executable, which i believe they should not:
```
${decker}/share/doc/decker/examples/decks/dialog.deck
${decker}/share/doc/decker/examples/decks/patedit.deck
${decker}/share/doc/decker/examples/lilt/life.lil
${decker}/share/doc/decker/examples/lilt/mandel.lil
${decker}/share/doc/decker/examples/lilt/maze.lil
${decker}/share/doc/decker/examples/lilt/podcasts.lil
${decker}/share/doc/decker/format.md
${decker}/share/doc/decker/images/audio.gif
${decker}/share/doc/decker/images/brushes.png
${decker}/share/doc/decker/images/cards.gif
${decker}/share/doc/decker/images/conprops.gif
${decker}/share/doc/decker/images/listener.gif
${decker}/share/doc/decker/images/logo.png
${decker}/share/doc/decker/images/mover.gif
${decker}/share/doc/decker/images/palette.png
${decker}/share/doc/decker/images/position.gif
${decker}/share/doc/decker/images/protoattrs.gif
${decker}/share/doc/decker/images/protoinstances.gif
${decker}/share/doc/decker/images/protomargins.gif
${decker}/share/doc/decker/images/protoprops.gif
${decker}/share/doc/decker/images/protosize.gif
${decker}/share/doc/decker/images/protowids.gif
${decker}/share/doc/decker/images/sounds.gif
${decker}/share/doc/decker/images/wings.gif
${decker}/share/doc/decker/lil.md
${decker}/share/doc/decker/lilt.md
```
Could you also try to run the `test` target in the Makefile during `checkPhase`?
```
running tests
no Makefile or custom checkPhase, doing nothing
```
