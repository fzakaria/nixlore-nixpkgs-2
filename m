From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 16:53:34 +0000
Message-ID: <140774.c1008335080@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008335080
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Look at eliminating the paths symbols and set them via environment variables (I have a patch that's nearly there for this).

That's an oversimplification. It is irrelevant whether you use env vars or not, you rather need to somehow disable emitting references (to at least `out`) *only* if they are not needed. Using the env var approach would actually make it impossible to catch a omitted reference needed by a package at build time.

The funny thing is that, with how things currently are (on non-`aarch64-darwin`), we get this for free. With the proposed change we need to work really hard to figure everything out. A robust solution would in theory be to convert `getDataDir` etc. to macros, so unused paths would never leak into an object file, but that's not really possible to do in a non breaking fashion.
