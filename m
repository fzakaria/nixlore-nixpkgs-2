From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: use buildcatrust build with python3Minimal
Date: Wed, 22 Jun 2022 19:10:28 +0000
Message-ID: <176291.c1163504188@nixpkgs.nixlore.dev>
In-Reply-To: <176291@nixpkgs.nixlore.dev>
References: <176291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176291#issuecomment-1163504188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue was that postFetch overrode the fetcher postFetch phase and extraPostFetch had to be used
> And fixing that broke some packages

Oh, I see.

I was actually wishing that FODs didn't allow any of the phases to be overridden at all.  When mantainers can do that it is way too easy for them to accidentally hardwire the current `stdenv` outpath hash into their expression (example: #171223).  Hydra never catches these mistakes because FODs are never rebuilt again.  So we end up with stuff in cachix that cannot be recreated after the next commit that changes `stdenv` or on non x86_64-linux platforms.

I haven't yet seen a case where moving the code from `fetchXYZ.postABC` into a separate `mkDerivation { src = fetchXYZ; buildPhase = postABC; }` would cause problems.  Maybe there is some use case I'm missing here...
