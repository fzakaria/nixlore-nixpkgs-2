From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Sun, 27 Aug 2023 22:57:07 +0000
Message-ID: <246515.c1694783596@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1694783596
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jq 1.7rc2 introduces a cycle between outputs and I'm not sure how to resolve it. `dev` depends on `bin` because of the default `propagatedBuildOutputs` value, and `bin` now depends on `dev` because of [jqlang/jq@583e4a2](https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100). We could:
> 
>     * Break the first link by not including `bin` in the propagated build outputs (I think this could break builds?)

Would break many builds because dev is the default output chosen.
 
>     * Break the second link using `removeReferencesTo`

This would be good.


>     * Merge `bin` and `dev` (how?)

By removing `dev` from `outputs`.
