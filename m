From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carlito: Use stdenv.mkDerivation
Date: Tue, 06 Dec 2022 12:04:52 +0000
Message-ID: <204734.c1339219504@nixpkgs.nixlore.dev>
In-Reply-To: <204734@nixpkgs.nixlore.dev>
References: <204734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204734#issuecomment-1339219504
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disagree. `fetchzip` now splices the `postFetch` argument into its own `postFetch` and if it changes interface again, we won't know until someone tries to rebuild (because nobody would think to check the hash of its callers).

I could rewrite it to use `runCommandNoCC` or something instead?
