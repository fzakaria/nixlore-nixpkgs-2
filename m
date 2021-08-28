From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch: RuntimeError: fft: ATen not compiled with MKL support
Date: Sat, 28 Aug 2021 21:22:09 +0000
Message-ID: <135488.c907691261@nixpkgs.nixlore.dev>
In-Reply-To: <135488@nixpkgs.nixlore.dev>
References: <135488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135488#issuecomment-907691261
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my experience it's a really good idea to get acquaintained better with overlays! This mechanism is very much in the spirit of functional programming and Nix (composability!). The only major gotcha is that `packageOverrides` for Python do not compose (see https://github.com/NixOS/nixpkgs/issues/44426), but it can be overcome by keeping an attrset of customized Python packages until the "last moment" to override Python itself.

I'll draft a PR to add a passthru attribute to `pytorch` derivation, otherwise it would be quite messy to extract the actual `blas` derivation used. This way you'd be able to use an assert in your expression.
