From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A strategy for evolving the `pkgs/by-name` CI checks
Date: Wed, 27 Sep 2023 19:45:36 +0000
Message-ID: <256788.c1737979351@nixpkgs.nixlore.dev>
In-Reply-To: <256788@nixpkgs.nixlore.dev>
References: <256788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1737979351
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm conflating two related issues here though:
- CI not triggering again as stricter tooling is introduced on the base branch, therefore breaking master if they're merged
  - This is ideally fixed by just re-triggering that CI check for all old PRs.
  - The above approach may be more suitable if it's too expensive to do that however.
- The `nixpkgs-check-by-name` tooling being used from a channel, so updates to it are delayed
  - Only this seems to require an approach as above, but only with a single PR to fix the new checks for the base branch, and only once the channel updates.
  - At that point, a CI re-trigger should also be done.

I think I'll have to write this down again..
