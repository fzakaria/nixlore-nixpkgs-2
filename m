From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.13.5 -> 1.13.6 + reformatting
Date: Wed, 24 Mar 2021 07:43:37 +0000
Message-ID: <117405.c805579319@nixpkgs.nixlore.dev>
In-Reply-To: <117405@nixpkgs.nixlore.dev>
References: <117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117405#issuecomment-805579319
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> side question: Why is nixosTests passed as a function argument? It is never (explicitly) used anywhere.

You usually do `passthru.tests = { inherit (nixosTests) gitea; };` or sth. similar to associate a package with a VM test. This is helpful for e.g. ofborg or r-ryantm (IIRC) to also run the VM tests.

Not sure though why this isn't used here atm. Feel free to add this and check it with `nix-build -A gitea.tests`.
