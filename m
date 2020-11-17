From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Tue, 17 Nov 2020 08:04:37 +0000
Message-ID: <95903.c728757411@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-728757411
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash Do you have a link to your branch, or instructions for other folks with a DTK to try out the currently-partially-working version of Nix?

I've tagged something that works as [apple-silicon-1](https://github.com/thefloweringash/nixpkgs/tree/apple-silicon-1). It's incredibly messy, the commit history is equally messy, and still needs a ton of work. However, it can cross-compile bootstrap tools to aarch64-darwin, and then natively build things like `hello` and `nix`. My development branch is [parrot-principles](https://github.com/thefloweringash/nixpkgs/tree/parrot-principles), but I make no guarantees about anything working there and will rebase and rewrite it frequently.

My cross compilation source machine is x86_64-darwin running 10.15. It should be possible to "cross compile" on aarch64 Mac via rosetta, but I haven't tried it.

---

To natively compile, install regular x86_64-darwin nix and update nix.conf to include
```
extra-platforms = aarch64-darwin
```

Natively building hello

```
$ nix-build --argstr localSystem aarch64-darwin -A hello
```

---

Cross compiling hello:

```
$ nix-build --argstr crossSystem aarch64-darwin -A hello
```

---

Cross compiling bootstrap tools:
```
$ nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix --argstr crossSystem aarch64-darwin -A build
```
