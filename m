From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 14 Sep 2026 10:05:52 +0000
Message-ID: <205690.c5662302849@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-5662302849
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to see how close I can get to `nixpkgs.hello` having the same closure whether or not `strictDepsByDefault` / `structuredAttrsByDefault` are enabled on the instance of nixpkgs before I get bored or frustrated.

Arbitrary milestone reached (on staging):

```
nix-repl> pkgs = import ./. { }                                                                                                                                                         
nix-repl> pkgs.hello
«derivation /nix/store/g7fvi4lyfhc0x2jn09ppnyhy529jclxi-hello-2.12.3.drv»
nix-repl> pkgsSASD = import ./. { config = { structuredAttrsByDefault = true; strictDepsByDefault = true; }; }
nix-repl> pkgsSASD.hello
«derivation /nix/store/g7fvi4lyfhc0x2jn09ppnyhy529jclxi-hello-2.12.3.drv»
```

The `outPath`s have been identical for a while, but with https://github.com/NixOS/nixpkgs/pull/552662 this is now the same derivation.

Thanks to all who helped with with reviewing and fixing up issues that fell through the cracks!

The Go compiler is also the same derivation now, and after https://github.com/NixOS/nixpkgs/pull/555294 individual packages with `vendorHash` set should be "SA/SD-ready" (of course arbitrary dependencies will still often change the derivation).

I'm hoping to get Rust into the same state as well (it's a couple of PRs away still), but maybe I need a break from this kind of thing :)
