From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Fix the function locations always pointing to master
Date: Fri, 14 Apr 2023 15:06:11 +0000
Message-ID: <226057.r1385644092@nixpkgs.nixlore.dev>
In-Reply-To: <226057@nixpkgs.nixlore.dev>
References: <226057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226057#pullrequestreview-1385644092
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> because Hydra is where the revision should come from

Actually, the manual is built directly from the flake (`nixpkgs#htmlDocs.nixpkgsManual`): check out https://github.com/NixOS/nixos-homepage/blob/master/flake.nix#L137 (the inputs are [updated](https://github.com/NixOS/nixos-homepage/blob/master/scripts/update.sh#L5) [hourly](https://github.com/NixOS/nixos-homepage/blob/master/.github/workflows/cron.yml)). But Nix indeed sets `rev`, not `revision`, so this fixes it.

Ideally we should probably point to the stable branch instead of the specific revision, which https://github.com/NixOS/nixpkgs/pull/203994 does, but I've lost all motivation to work on that.

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
