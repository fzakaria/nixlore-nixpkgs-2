From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Wed, 15 Nov 2023 16:53:32 +0000
Message-ID: <164630.c1812906294@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1812906294
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, after rereading your comment and my message, my message does not feel as clear, as it could be.

You cannot detect whether a Haskell library triggers this bug by looking at its runtime closure. As I said, the closure is expected to be huge. A Haskell library triggers this bug, if it contains a store-path reference to itself in its compilation output. (A library might also contain self-references in other parts of its outputs, e.g., in the docs, but that’s not an issue because those don’t get linked into the final binary.) I assume you could try to figure that out with the `strings` utility, but I have never tried.
