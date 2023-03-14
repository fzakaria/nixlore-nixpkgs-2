From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 14 Mar 2023 17:19:51 +0000
Message-ID: <217243.c1468514649@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1468514649
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mention this in the team meeting, but I don't think we need `__cleanAttrs = "warn"`, I think we can just make `__cleanAttrs = true` warn for one release, then throw for one release, then actually remove the attributes in another release. We'd still get the same benefits (just not immediately), it adds little complexity to the code, and could probably prevent a lot of frustration depending, especially if we'd like to make `__cleanAttrs` widely used.
