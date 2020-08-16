From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toApp
Date: Sun, 16 Aug 2020 21:15:41 +0000
Message-ID: <95615.c674578941@nixpkgs.nixlore.dev>
In-Reply-To: <95615@nixpkgs.nixlore.dev>
References: <95615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95615#issuecomment-674578941
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an entirely reasonable question and also one that @domenkozar was making in his comment in the previous PR: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524887708 (which also stalled the previous PR).

Assuming that `lib.toApp` gets merged today, it doesn't prevent to extend the heuristic (and port it back to `nix run`).

Previously I thought that build-time checking would necessarily require double the number of derivations. But your question actually gave me the idea that it could be possible to just make it an extra stdenv.mkDerivation attribute that can be verified in the checkPhase.
