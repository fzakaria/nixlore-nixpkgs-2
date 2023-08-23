From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Wed, 23 Aug 2023 14:57:16 +0000
Message-ID: <250777.c1690119788@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1690119788
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best way to go about it is what @Uthar has done by packaging `lem` as a standalone lisp package, then packaging `lem-ncurses` and `lem-sdl2` as separate lisp binaries using `(sb-ext:save-lisp-and-die)` (see: https://github.com/lem-project/lem/blob/main/scripts/build.lisp) like `stumpwm` does it, packaging them as binaries seems to make startup faster compared to a script with starts `sbcl` and `(asdf:load-system)`s lem.
Packaging them as lisp executables is also nice so you can install it globally and don't have to add `lem` to `sbcl.withPackages` in lisp dev shells.

The only questions I have with this approach are three
1. Should we separately package all the lem extensions one by one and add them as dependecies for `lem` or just directly bundle all their dependecies to `lem` itself?
2. It would be nice to have a `lem.withPackages` or something similar to bundle extra lisp packages with `lem`, something similar to `emacs.withPackages`
3. What would be the best way to add lisp packages to the `lem` executable's sbcl from dev shells? This is important since if `lem` is built as an executable it uses its image's sbcl when using lem's lisp-mode and lisp-repl rather than the `sbcl.withPackages` you would define in your `shell.nix`, I'm not sure if there's a way to use another sbcl instance though.
