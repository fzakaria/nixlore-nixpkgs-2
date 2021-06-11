From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 10:22:24 +0000
Message-ID: <113661.c859477328@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859477328
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `preds` seem redundant to me since they just give a name to already existing operators. It's more idiomatic to use the operators (e.g. `p x && q y`, not `(union p q) x`).

When fully applied, indeed, but when partially applied (e.g. when combined with `filter`), it looks more readable to me to read `filter (preds.union p q)` than `filter (x: p x || q x)`. (note that I did not export the contents of `preds` inside `lib`...).

More generally, maybe I misunderstood the purpose of `lib`... Where should I locate well-documented general purpose functions that I find useful to use in many places (e.g. `coq` and `coqPackages`) and that other people might find useful too? Keeping it as it is today has limits: why would one expect to find `switch` inside a piece of lib called e.g. `coq.lib`?
