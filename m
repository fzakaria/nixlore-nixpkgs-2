From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28: flicker present (extra redraws?) on darwin, not on homebrew
Date: Wed, 18 Jan 2023 02:01:58 +0000
Message-ID: <109997.c1386358943@nixpkgs.nixlore.dev>
In-Reply-To: <109997@nixpkgs.nixlore.dev>
References: <109997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109997#issuecomment-1386358943
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting flickering behaviour in Mac OS, only from nixpkgs.

I've started collecting various methods for building Emacs in Nix in a single flake: "https://github.com/hraban/emacs-nix". So far, all three methods give me the same flickering.

When I build Emacs locally, from source, without Nix at all, I don't get any flickering. Here's what I use:

```
CC=/usr/bin/clang make configure="--enable-link-time-optimization --with-imagemagick --with-json --with-modules --without-dbus CFLAGS='-O3 -march=native'"
make install
```

N.B.: This is pretty similar to my `github:hraban/emacs-nix#from-src` derivation, but of course it must be picking up on some kind of system-wide dependency that isn't available to the Nix build. Notably it's the exact same Emacs source (latest master), without any patches, so for sure this is a build problem.

The [nix wiki's suggestion](https://nixos.wiki/wiki/Emacs) to use the community overlay and apply mac-port patches (`github:hraban/emacs-nix#mac-port`) doesn't solve it for me, either.

The closest description I've found of the symptoms I observe is in this obscure Stackoverflow answer: "https://emacs.stackexchange.com/a/60005". He seems to talk, though, about the Mac port---note that I observe the same flickering in a build from unmodified Emacs source without any patches.

And since I'm braindumping my entire Emacs+nix+mac story here, there's another odd symptom I observed with Nix builds: if I C-g at the "wrong" time, it looks like I completely kill some kind of "redraw" process, and Emacs completely stops drawing anything until I restart it. It accepts hotkeys fine (C-x C-c 🙄).

Sorry for the unstructured state dump. I'm still debugging this and I'll post here with further updates as I find them. But if I don't write this down now I'll never post :P

PS: I'm absolutely no Mac build specialist, but afaik `MAC_OS_X_VERSION_MAX_ALLOWED` is about the _latest_ version of Mac that your source code can target. So you wouldn't break anything _before_ anything, but any mac OS APIs that you rely on that were available _after_ that version won't be available to your program. As I understand it, if you don't care about older macs but instead want to allow your app to use the latest and greatest APIs, you want to play with `MAC_OS_X_VERSION_MIN_REQUIRED`. [Mac system headers](https://opensource.apple.com/source/CarbonHeaders/CarbonHeaders-8A428/AvailabilityMacros.h.auto.html) have a table explaining this, which gets more confusing the longer I look at it.

Please send me any suggestions you have for derivations. I'm happy to add them to the flake and grow our motley corpus of broken Emacs builds. :)
