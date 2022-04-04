From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: 0.6.0 -> 22.03
Date: Mon, 04 Apr 2022 10:37:33 +0000
Message-ID: <167160.c1087392052@nixpkgs.nixlore.dev>
In-Reply-To: <167160@nixpkgs.nixlore.dev>
References: <167160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167160#issuecomment-1087392052
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the compiled grammars were included as part of the older package we may wish to get this enabled again before merging.

This should be done, since otherwise it would break some people's setups (including mine). For this we need an update script that will use git to fetch the grammars and write commit and hashes to a file, then a Nix expression can use these to generate `pkgs.fetchGit` entries, and these then can be built and shipped with the package derivation. This is already done in upstream helix repo like so https://github.com/helix-editor/helix/blob/master/grammars.nix. This should just be adapted to work with nixpkgs, as nixpkgs disallows `builtins.fetchTree` afaik (restricted eval), but if an update script is made this shouldn't be a problem.
