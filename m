From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Thu, 21 Apr 2022 17:17:50 +0000
Message-ID: <168816.c1105488340@nixpkgs.nixlore.dev>
In-Reply-To: <168816@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#issuecomment-1105488340
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actively use TruffleRuby and have been in the process of investigating a fix for it. This will make the investigation just slightly harder to do, I guess — the customized call to get it back is like [shown here](https://github.com/NixOS/nixpkgs/pull/168908)?

Regarding the fix, here's one issue my friend and I opened upstream so far: https://github.com/oracle/graal/issues/4478

It's a pretty interesting issue - the Nix builder was running `patchelf` over a bunch of shared libraries that actually contain LLVM bitcode for Sulong (they are Ruby C extensions compiled for TruffleRuby), and the changes `patchelf` made exposed a bug in Sulong's implementation of ELF loading. Hopefully they fix this upstream, but I also experimentally verified that I can build a much-less-broken TruffleRuby locally by making `patchelf` skip those files. There are a few kinks to iron out, and I've been busy, but I may be able to make a nixpkgs PR for this soon.

I had a related general question: is the nixpkgs derivation still only fetching release jars from upstream? I am curious what it would take to make building from source work, because that might give us some more flexibility around avoiding patchelf. I can see how it might be a big effort, though.

By the way, thank you to everyone who's worked on packaging GraalVM for nixpkgs. It's very interesting stuff and I've started successfully experimenting with implementing a Truffle language. :slightly_smiling_face:
