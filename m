From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Thu, 14 Jan 2021 12:23:06 +0000
Message-ID: <109270.c760163142@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-760163142
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @phile314,

thanks for your response!

Unfortunately, the experiments on the `spotty` helper application I stared yesterday weren't really successful:

The Cargo project of `spotty` uses Cargo's `replace` feature to [switch out](https://github.com/michaelherger/spotty/blob/master/Cargo.lock#L1222) the dependency of `rust-crypto` with a specific feature branch (something related to AES with AVX2 that was [discussed here in librespot](https://github.com/librespot-org/librespot/issues/128)). 

Unfortunately, this clashes with #30742 as `cargo vendor` seemingly still has no proper support for `replace` dependencies, which means building the app simply through `buildRustPackage` fails.

And since `spotty` uses a [custom version of librespot](https://github.com/michaelherger/spotty/blob/97b7ca3cec9999d9131a73935c08eda74b45a9d3/Cargo.lock#L568), I'm currently not sure if I can simply remove the replace definitions or not (I can't find the respective entry in the fork's [Cargo.lock](https://github.com/michaelherger/librespot/blob/8c2bd4e0e2323ee1f835d28a6aa9ede700e7497c/Cargo.lock)). I'll have to investigate further.
