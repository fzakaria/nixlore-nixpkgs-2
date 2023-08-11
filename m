From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Fri, 11 Aug 2023 04:55:20 +0000
Message-ID: <243390.c1674211230@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1674211230
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We were discussing this [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$A5pgLY6nCLjRx_LD4x3-OUe5RcpPbNKLfSF68X9nmUA?via=nixos.org&via=matrix.org&via=nixos.dev), where @lilyinstarlight made a great point:
>
> To get the property of being able to rebuild a system without internet, [`keep-outputs = true`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=NIX_PATH#conf-keep-outputs) should work (mostly, Nix GC has some problems).

This is massive. It's almost keeping all compilers on your machine.

> Yeah it's a tradeoff, but derivations should be preferred because:
>
>     * They can be built in parallel, whereas Nix evaluation is always serial
>
>     * They can be cached individually, whereas Nix evaluation can't currently

I have to point out that parallel is not always better, especially for ~40 LoC in Nix which runs < 1ms for any reasonable configuration file. Derivations add a >100ms penalty before doing anything. It's already a pain to cost `nixos-rebuild` >5s (already longer than the whole evaluation time) on each `systemd*service` config drvs which are updated on `systemPackage` change, which again may be caused by a single configuration update.

More contexts: Nix derivations are so heavy and make them hard to be done in a small granularity. My experimental project [nocargo](https://github.com/oxalica/nocargo) suffers from this a lot. When compiling lots of small Rust crates, the derivation penalty is almost as large as compilation itself.
