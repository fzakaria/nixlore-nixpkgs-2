From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merge some of flake-utils into nixpkgs
Date: Tue, 18 Jan 2022 19:48:18 +0000
Message-ID: <123117.c1015778014@nixpkgs.nixlore.dev>
In-Reply-To: <123117@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117#issuecomment-1015778014
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like to have some of this in nixpkgs, but I don't think this is the right approach. `mapAttrsJump` is mildly confusing the way it's written, and it's rather specialized, and it requires picking the systems to support which is just likely to cause a lot of flakes to pick the wrong set (such as picking just tier1) when they don't actually have any reason to restrict it. I'd rather see this be a little more flake-focused, and in particular I'd prefer to see flake-utils's `eachSystem` and `eachDefaultSystem` just copied as-is.

`eachDefaultSystem` could potentially be renamed to something like `eachHydraSystem`, but that's a little more opaque and not as approachable by folks who aren't familiar with hydra. The name `eachDefaultSystem` is much more obviously the right thing to pick for most people. It could still be defined in terms of `lib.systems.supported.hydra` but this could be considered an implementation detail (e.g. nixpkgs should feel free to add systems to the list even if they're not supported by hydra, though I don't know if there's a reason to ever do so).

Given the flake-specific nature of this, I would propose that this go into a new `lib.flakes` library. And flake-utils's `allSystems` should probably be copied into `lib.systems` somewhere. I don't know if the list corresponds with anything that exists in nixpkgs already, but I don't see anything obvious in `lib.systems` that matches it. (**EDIT**: It comes from `lib.platforms.all`)

---

Also as a side note, `lib.systems.supported.tier1`/`tier2`/`tier3` appears unusable. I see this PR has a TODO referencing an RFC, but the tier1/tier2 lists don't even include all hydra platforms, and in particular don't include aarch64-darwin. nixpkgs should most definitely not encourage a standard flake pattern that does not support the current crop of Apple hardware.
