From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flake check mentions cabal2nix in its error message
Date: Sun, 17 Jul 2022 14:11:40 +0000
Message-ID: <181855.c1186530493@nixpkgs.nixlore.dev>
In-Reply-To: <181855@nixpkgs.nixlore.dev>
References: <181855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181855#issuecomment-1186530493
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`developPackage` uses `cabal2nix` during evaluation via ifd, so to evalute `packages.aarch64-linux` requires building a derivation. Since your setup uses native compilation for this, it is impossible to evaluate this attribute path on `x86_64-linux`.

At least this would be my guess, I don't know what `nix flake check` does exactly. As I see it, this is not a bug, but a case of holding it wrong.
