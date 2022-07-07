From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Thu, 07 Jul 2022 19:46:00 +0000
Message-ID: <176661.c1178142499@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1178142499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only failure so far is a hash mismatch, which I assume it will tell me what when it is done (since the fixed output derivation is just named “source”). There is still a lot to build though.

Thats fine. There are some not easily fixable hash mismatches there which the maintainer of the packages need to fix. Most of them are already in master so I did not invest to much time.

> So far, 225 out of 1619 packages built with 27 failures. I’ve noticed a number of the failures are due to trying to listen on localhost for connections during testing and failing (due to my having `sandbox = relaxed` in `nix.conf`). I did notice that e.g., butler is failing because it cannot find `Cocoa.h`, but it doesn’t declare any Darwin-specific `buildInputs` at all. I assume there will need to be a round of cleanup to fix Darwin build failures due to situations like that.

I would suggest to focus on regressions for now and fix already broken packages later.

> I’ve seen this one a few times, but I don’t know what to make of it due to my lack of familiarity with Go.

I didn't properly look into this but I think the project has ``go 1.13`` set in their go.mod file which is quite old and might not properly support aarch64-darwin or upstream needs to update their go.sum file.

---

So any task left on this one? Do we want to merge it and get the go 1.18 override in place?
