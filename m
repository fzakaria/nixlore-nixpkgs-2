From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2Nix: Use wrapped cabal2nix
Date: Sun, 03 Jan 2021 16:18:08 +0000
Message-ID: <108248.c753640571@nixpkgs.nixlore.dev>
In-Reply-To: <108248@nixpkgs.nixlore.dev>
References: <108248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108248#issuecomment-753640571
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunately quite hard to know *why* `cabal2nix` falls back to using `nix-prefetch-url`. However, I can say with pretty good confidence that the relevant logic is https://github.com/NixOS/cabal2nix/blob/88b8edb59ad0076f140e9948f233a43d6dfb842b/src/Distribution/Nixpkgs/Fetch.hs#L103.

That is, the `process` call at the end of `fetchLocal` fails for some reason, causing us to fall through to `localArchive`, which calls `nix-prefetch-url`.
