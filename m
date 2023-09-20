From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchMvnDeps: init
Date: Wed, 20 Sep 2023 06:38:15 +0000
Message-ID: <256176.c1727059221@nixpkgs.nixlore.dev>
In-Reply-To: <256176@nixpkgs.nixlore.dev>
References: <256176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256176#issuecomment-1727059221
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm thinking is that since we don't have a setupHook in maven, anyone using `mvnDeps = fetchMvnDeps ...` would have to provide an explicit `buildPhase` applying `maven` on `mvnDeps`. This seems strictly worse than the equivalent in Rust or #255243, where the derivation of [the lemminx package](https://github.com/tricktron/nixpkgs/blob/de51d3734670e0682673376aee46db50703213a2/pkgs/development/tools/language-servers/lemminx/default.nix#L23-L30) is much cleaner than in #256243.
