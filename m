From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Tue, 22 Aug 2023 18:21:04 +0000
Message-ID: <250777.c1688696862@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1688696862
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just seeing this now, but I had a flake for lem that seems to work fine if it may help (loading contrib systems doesn't work, they need to be `(asdf:load-system)` in the derivation (which unfortunately causes a rebuild), in which case some work, but some other don't since they use `(ql:quickload)` within themselves (such as `calc-mode`), they'll need to be patched to use `(asdf:load-system)`).

https://github.com/dariof4/lem-flake/

I added a `lem.withPackages` to my flake so you can have lem with some extra lisp packages able to be `(asdf:load-system)`'ed, this would probably be nicer if they were automatically loaded, but I think that would require making the executable a lisp script that loads the specified systems and then runs `(lem:main)` rather than turning lem into an executable sbcl image like I did.

There's a bit of a problem packaging lem into an executable binary though imo, and that is the fact that it uses it's own sbcl image for lisp-mode and the lisp repl, so if you have a flake that defines a `sbcl.withPackages` lem won't be aware of those packages, and due to not using quicklisp on nixos it can't quickload them from whatever, this means that you'd need add lem (along with any lem extension) in `sbcl.withPackages` in your lisp development shell, but that's annoying since I think most people would like to define their editor (and extension packages) not in their dev shells, but in their user/system configuration.

I think there are ways to go about it though, setting `CL_SOURCE_REGISTRY` in your lisp dev shell to point to lisp packages makes them able to be loaded with `(asdf:load-system)` in lem even if it's using it's own sbcl image.

I'd also like to mention that the roswell installation method works fine afaik, although it's not really a nix way to go about it :P.
