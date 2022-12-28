From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: add interpreter path to sandbox
Date: Wed, 28 Dec 2022 16:04:13 +0000
Message-ID: <132694.r1231751135@nixpkgs.nixlore.dev>
In-Reply-To: <132694@nixpkgs.nixlore.dev>
References: <132694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132694#pullrequestreview-1231751135
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Regarding this PR's scope, the change seems rather straightforward.

----------

From what I can tell from reading [the Nix source code](https://github.com/NixOS/nix/blob/3dbf9b5af5950b615ec685c1f4155b1c8698bb78/src/libstore/build/local-derivation-goal.cc#L597) (🙄), adding `interpreter` to `sandbox-paths` should be enough to get the closure of its store path as well. So, after careful testing, we might remove `interpreterSandboxPath` altogether (and maybe investigate https://github.com/NixOS/nixpkgs/pull/143060#issuecomment-955634377 as I have no idea what's going on there).

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
