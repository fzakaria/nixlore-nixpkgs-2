From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Sun, 27 Aug 2023 20:03:57 +0000
Message-ID: <246515.c1694749281@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1694749281
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jq 1.7rc2 introduces a cycle between outputs and I'm not sure how to resolve it. `dev` depends on `bin` because of the default `propagatedBuildOutputs` value, and `bin` now depends on `dev` because of https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100. We could:

- Break the first link by not including `bin` in the propagated build outputs (I think this could break builds?)
- Break the second link using `removeReferencesTo`
- Merge `bin` and `dev` (how?)
