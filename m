From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 23 May 2022 07:14:03 +0000
Message-ID: <173218.c1134272991@nixpkgs.nixlore.dev>
In-Reply-To: <173218@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#issuecomment-1134272991
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because nix doesn't have a stable enough API yet, so building against latest nix occasionally fails. I prefer hydra not failing to build whever nix is bumped.

I think hydra is important enough to be updated in parallel to nix, so not pinning it would make sure of that.

> It's indeed on 2.8 now.

Right, I just realized the fix just has not [hit unstable yet](https://nixpk.gs/pr-tracker.html?pr=173218).

> Feel free to locally override, with the sidenote that it'll inevitably fail to build one day.

We should not force people to build their own hydra just to have consistent nix behavior out of the box. So alternatively, to make the current scheme work, maybe we could passthru `nix` in the hydra expression, so that information is more easily accessible.
