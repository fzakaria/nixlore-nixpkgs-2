From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Thu, 26 Aug 2021 03:38:54 +0000
Message-ID: <135345.c906067592@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-906067592
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `autoSignDarwinBinariesHook` is a blunt instrument and we should avoid it where possible. The current implementation in nixpkgs has wrappers around `ld`, `install_name_tool`, and `strip` to mimic a regular build environment so nothing special _should_ be required. However working is better than not, so using it here is ok until we can determine why it’s required.

As for the change to the hook ordering. It should run as late as possible so that it can correct the signature after any other steps that rewrite the binaries. In the default `fixupPhase` the last step is the `postFixup` hook. If I read correctly, the `postFixupHooks` are run after the derivation’s `postFixup`, so this change guarantees the signing hook runs after the derivation’s logic, which is an improvement. However the `fixupOutputHooks` are explicitly intended to run over all outputs:

https://github.com/NixOS/nixpkgs/blob/66933d5f137a98b52f04a6959bad16e5faaedea8/pkgs/stdenv/generic/setup.sh#L1128-L1132

I think this logic needs to be repeated in the signing hook to correctly handle split output derivations. Apart from that, LGTM.
