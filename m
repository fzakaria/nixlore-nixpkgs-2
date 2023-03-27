From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: throw instead of marking as broken package
Date: Mon, 27 Mar 2023 09:05:30 +0000
Message-ID: <219846.c1484775291@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846#issuecomment-1484775291
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really doubt that they'll rework their build system just because we ask. Maybe if we did the work, but I'm certainly not up for it. 

agreed.

> I could maintain a manual (non-generated) package for cqueues if you like. I mean, even the name luajit20200726.52-cqueues-20200726-0 is quite a nonsense and overall I can't see the benefits.

Please dont (or not in nixpkgs). I know the system is not perfect actually but it is improving and having everything generated provides incentive to fix things for all packages. 

> I can't see why luajitPackages.cqueues was not marked as broken before this PR.
> The .disabled part for cqueues is overridden in overrides.nix but somehow that doesn't work now.

ha I see. That's the root issue, The mechanism with overrideLuarocks is complex, I wonder if it could be simplified with the new  mkDerivation accepting function like `mkDerivation (attrs: {})`

> I actually believe that even generally, meta.broken is much preferred to explicit throwing. 

Here I disagree, especially in the lua case where each lua version is its own ecosystem, a package is not "broken" if it's not available for a not supported interpreter: ideally it should not even be present in the interpreter attribute set. It's kind of convenient to have it (helps with discoverability, overrides etc) which is why we keep it. For instance I use nixpkgs-review quite a bit (not on this PR though it seems sry) and having it report packages broken while they were never meant to work in the first place was bad and one of the motivation for this.
