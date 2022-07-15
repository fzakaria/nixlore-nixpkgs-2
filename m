From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Fri, 15 Jul 2022 07:33:02 +0000
Message-ID: <181536.c1185263560@nixpkgs.nixlore.dev>
In-Reply-To: <181536@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#issuecomment-1185263560
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea to add to make:

```nix
passthru.tests = {
  makeWithGuile = finalAttrs.finalPackage.override (o: { guileSupport = true; });
  makeWithGuileInOverlay = (pkgs.extend (prev: final: {
    # make sure that the override doesn't break bootstrapping
    gnumake = gnumake.override { guileSupport = true; };
  })).gnumake;
}
```

That is assuming `gnumake =` is the correct way to trigger the problem in an overlay?

Other than that, I haven't done a ton of bootstrapping related work, so I'd appreciate another review, as `inBootstrap` is a new solution to a problem that we must have solved before.
