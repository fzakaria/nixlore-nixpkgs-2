From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Wed, 24 May 2023 06:55:12 +0000
Message-ID: <222354.c1560551861@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1560551861
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse, quick question -- can you speak to the requirements that led to `caddy fmt` being conditional on whether we're cross-compiling? (Relevant insofar as the proposal above would replace it with code that needs to run unconditionally for consistent behavior).

Yes, this is the correct behaviour. See https://github.com/NixOS/nixpkgs/blob/b0671cbf1e5c443f7fbfd4941ee0f8a151435114/nixos/modules/services/misc/nix-daemon.nix#L64.

We do something like this in a few modules, but here is another way to handle it that will probably suit your needs: https://github.com/NixOS/nixpkgs/blob/7a697fefe2f3ef5185e84f15a03229991f6e5c3f/nixos/modules/services/networking/ssh/sshd.nix#L11
