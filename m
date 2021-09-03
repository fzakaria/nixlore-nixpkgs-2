From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Fri, 03 Sep 2021 08:12:05 +0000
Message-ID: <133655.c912349146@nixpkgs.nixlore.dev>
In-Reply-To: <133655@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#issuecomment-912349146
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 why merge with the next hotspot release, which may be arbitrarily far in the future? my pr works on the current version.

@1000teslas Ah, I had misunderstood, thinking that a git version of hotspot is needed, but your force pushes actually keep the versions as is.

No need to delay it then.

The last issue I found is

```
error: build of '/nix/store/pmfn01k8dbpyd5d6frsn15f6xp78840i-rustc-demangle-0.1.20.drv' failed
```

on `darwin` (see https://logs.nix.ci/?key=nixos/nixpkgs.133655&attempt_id=8c83cb21-caa7-422c-a124-83f2cc753c23).

Is rustc-demangle supposed to work there? If not, we should restrict its `platforms` like for `hotspot`.
