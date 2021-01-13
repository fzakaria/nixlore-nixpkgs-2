From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhall-json, dhall-lsp-server, dhall-yaml: unmark as broken
Date: Wed, 13 Jan 2021 04:11:00 +0000
Message-ID: <109126.c759192488@nixpkgs.nixlore.dev>
In-Reply-To: <109126@nixpkgs.nixlore.dev>
References: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126#issuecomment-759192488
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcwitt When trying to build these packages locally, I am seeing the same failure with `haskellPackages.tasty-expected-failure` that you posted above.

I'd suggest first reporting this upstream on the `tasty-expected-failure` repo (although if you first tried to determine whether you could reproduce this without nix, that would probably be helpful to the maintainer).

Then, either disable the tests for `dhall-yaml` (so that `tasty-expected-failure` doesn't get pulled in), or disable the tests for `tasty-expected-failure` so that `dhall-yaml` can use it.

Also, feel free to just drop `dhall-yaml` from this PR and open up another PR in the future for it.  I've confirmed that `dhall-lsp-server` and `dhall-json` compile fine, so I am happy to merge the two of them in.
