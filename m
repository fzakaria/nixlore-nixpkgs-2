From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: bring over changes from recent nix-cl
Date: Mon, 10 Oct 2022 07:16:56 +0000
Message-ID: <193754.c1272877277@nixpkgs.nixlore.dev>
In-Reply-To: <193754@nixpkgs.nixlore.dev>
References: <193754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193754#issuecomment-1272877277
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm moving a discussion from https://github.com/Uthar/nix-cl/issues/9 here because I think it has more appropriate reach:

I'd like to define overlays on the Lisp packages and I suspect that we need to introduce one more layer of indirection to make this work. Specifically I think that we need to define each Lisp package as a _function_ that returns a derivation, like this [random python package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/acme/default.nix), so that the [callPackage design pattern](https://nixos.org/guides/nix-pills/callpackage-design-pattern.html) can be used to regenerate each package with different dependencies.

The issue now is that the only parameter we can pass into the Lisp package collection is which Lisp compiler to use, and then it uses that to generate derivations with `build-asdf-system`, and once those derivations are defined then it is hard to update them in non-trivial ways (like the overlays use cases.)

So would it possibly make sense to copy the python packages design and generate a `callPackage`-compatible interface for each Lisp package so that we can do overlays? Or (very likely) do I misunderstand the whole situation?
