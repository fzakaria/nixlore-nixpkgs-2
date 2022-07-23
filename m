From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Sat, 23 Jul 2022 19:39:05 +0000
Message-ID: <181299.c1193178277@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#issuecomment-1193178277
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since each project pins all of its dependencies, their nix-shells may use different versions of pre-commit. For consistency, committing to a project should run the version of pre-commit specified by that project; i.e. the version used to install the hooks via nix-shell.

Agreed, but my concern is what happens when one doesn't use something that automatically installs the hooks, and ends up GCing their only copy of `pre-commit` since they don't have it in their PATH. Maybe that's a very uncommon case, or maybe I'm confusing myself, not sure.

I think we should just prepend, you're right, but I'm not really sure.

cc @roberth -- what do you think about all of this?
