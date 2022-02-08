From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] haskellPackages: update stackage and hackage
Date: Tue, 08 Feb 2022 11:07:02 +0000
Message-ID: <158410.c1032486211@nixpkgs.nixlore.dev>
In-Reply-To: <158410@nixpkgs.nixlore.dev>
References: <158410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158410#issuecomment-1032486211
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HLS started to link dynamically against other libraries and GHC itself: https://github.com/haskell/haskell-language-server/commit/3f12824f0f1776f7935a1652e09f02a019c86f65

I'm not sure if this means anything for closure size, in theory it looks like a welcome change in terms of functionality, but maybe doesn't solve a huge problem for us, as GHC, the libraries and system dependencies would usually match in a nix development environment (although I am pretty sure that there are a lot of non-usual cases as well).

In any case we need to prevent GHC from adding `/build/*/dist/build` to RPATH for GHC 9.2.1. Currently trying to figure out if this is a new regression in 9.2.1 or something that has always been a problem with GHC.

Edit: Seems to be an universal "issue" which is easily fixed by `enableSharedExecutables`.
