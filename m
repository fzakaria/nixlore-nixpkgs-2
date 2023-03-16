From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Thu, 16 Mar 2023 22:34:43 +0000
Message-ID: <217243.c1472852405@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1472852405
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can just make `__cleanAttrs = true` warn for one release

Then every package that wants to opt in would have to do it in the first release. I don't think that's a good approach, and the cost of `"warn"` is low enough.

I'd like to avoid blowing up the scope and merge this soon. It adds the mechanism, but avoids changing the policy, so that we can
 - start applying the solution on a small scale
 - start solving the engineering problem
 - gain data and experience to inform policy decisions
