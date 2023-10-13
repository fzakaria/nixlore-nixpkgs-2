From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A strategy for evolving the `pkgs/by-name` CI checks
Date: Fri, 13 Oct 2023 21:00:20 +0000
Message-ID: <256788.c1762216902@nixpkgs.nixlore.dev>
In-Reply-To: <256788@nixpkgs.nixlore.dev>
References: <256788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1762216902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay change of plans again, the above is way too messy and doesn't catch everything. Instead I'm thinking now of going for this:
- Pass both the base branch version and the merged PR version of Nixpkgs to `nixpkgs-check-by-name`
- The tool fails only if the PR violates any checks that passed on the base branch.

This way, there will be a gradual migration for every new check, because all new (and updated) PRs won't be able to make it worse.
