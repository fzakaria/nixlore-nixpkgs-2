From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableDebugging` does not work anymore: `error: attribute 'override' missing`
Date: Mon, 06 Sep 2021 21:03:22 +0000
Message-ID: <136756.c913851941@nixpkgs.nixlore.dev>
In-Reply-To: <136756@nixpkgs.nixlore.dev>
References: <136756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136756#issuecomment-913851941
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix repl -I nixpkgs=. '<nixpkgs>'

Welcome to Nix version 2.4pre20210802_47e96bb. Type :? for help.

Loading '<nixpkgs>'...
Added 14887 variables.

nix-repl> stdenv
«derivation /nix/store/ikgr1jlpvyqa7nci7p8r138n440vy7q2-stdenv-linux.drv»

nix-repl> pkgs.hello.stdenv
«derivation /nix/store/ikgr1jlpvyqa7nci7p8r138n440vy7q2-stdenv-linux.drv»

nix-repl> stdenv.override
{ __functionArgs = { ... }; __functor = «lambda @ /tmp/nixpkgs/lib/trivial.nix:327:19»; }

nix-repl> pkgs.hello.stdenv.override<tab>
pkgs.hello.stdenv.overrides
```
Does it mean `stdenv` and `pkgs.hello.stdenv` are the same object?
