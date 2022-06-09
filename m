From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Thu, 09 Jun 2022 22:58:37 +0000
Message-ID: <175498.c1151695578@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1151695578
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ideally using a design that is able to be ported back to the licenses system if it's successful.
> 
> That's extremely unrealistic. 

I don't think it would be particularly difficult to achieve. The new mechanism simply needs to be able to implement the old mechanism as its default behaviour, using replaceable functions.

> I think that the simplification proposed by this PR is _explicitly better_ (otherwise I wouldn't have opened it!)

Except it still can't allow or disallow by-source-type without having to replicate the whole loop logic in the predicate function, whereas duplicating the licenses' allowlist/blocklist attributes would enable users to make simple additions to lists.

I don't see it as worth diverging for something that's just _differently_ annoying.
