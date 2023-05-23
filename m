From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 19:40:39 +0000
Message-ID: <222354.c1560024512@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1560024512
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if we could get `filename` and `info` (or even just `info.ModTime()`, but I suspect it doesn't hurt to include the whole thing for others who want to avoid race conditions) from staticfiles's `ServeHTTP` stashed into an accessible context like that so we can adjust the headers based on them that sounds like it would be perfect for our needs.

Thanks for being open to modifications to help us achieve this - I know Nix is a very strange system at first sight and it's great to have an upstream willing to help accommodate our peculiar needs :) I assume that since all the plugins get linked into one binary there should be no appreciable performance overhead to doing things this way?
