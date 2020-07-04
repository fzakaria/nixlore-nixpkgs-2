From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lambda-builders: 0.8.0 -> 0.9.0; aws-sam-cli: 0.44.0 -> 1.0.0rc1
Date: Sat, 04 Jul 2020 11:05:22 +0000
Message-ID: <90584.c653752162@nixpkgs.nixlore.dev>
In-Reply-To: <90584@nixpkgs.nixlore.dev>
References: <90584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90584#issuecomment-653752162
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have this rebased onto `master` and building under `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 90584"`.

In particular, `aws-sam-cli` isn't very diligent about staying current with python packages, and many of its bounds are older than what's in nixpkgs. Where the new version doesn't appear to break things (I checked changelogs and PRs), I have relaxed the bounds instead of pulling in old versions. Where the new version appears risky, I have stuck with the existing derivation's approach of pulling in dependencies explicitly.
