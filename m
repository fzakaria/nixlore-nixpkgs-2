From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 17:59:46 +0000
Message-ID: <127948.c867842192@nixpkgs.nixlore.dev>
In-Reply-To: <127948@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#issuecomment-867842192
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it some more (and realizing I'm an idiot), the scheme executables that idris2 produces should not (and do not) depend the nix-store. Instead, they depend on whatever is linked in the current environment. So, executables that idris2 produces depend on the environments sh, scheme, zsh, etc, and not on the one that we build idris2 with. This is because the produced executables should run independently of what is in the nix store (otherwise the behaviour would be really weird).

As such, we have made the decision to not propagate dependencies, since it doesn't make sense (and I just forgot that I thought this through in the past already). So as long as idris2 builds in macOS, it's ok that the resulting executables depend on zsh (that is in PATH, not in nix-store). Likewise, the executables on linux and nixos depend on the path's scheme and racket and not the one in nix-store. It's the users responsibility to make sure there's always a scheme.

Thus, we don't need the propagations and macOS should be fixed with the addition of zsh as a build dependendy. Sorry about the confusion I caused.
