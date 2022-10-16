From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sun, 16 Oct 2022 13:32:19 +0000
Message-ID: <195562.c1279970982@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279970982
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And since we also allow defaults/examples (I don't see any reason to treat defaults differently from examples in this matter) to be documentation strings instead of Nix expressions

defaults have semantics, examples do not. there's `defaultText` for defaults that are not fully printable or have non-constant subexpressions.

> The examples are, in general, Nix expressions, a data type that does not have a structured representation in JSON.

*if* the expression involves lambdas or non-constant subexpressions (like accesses to `config` or any kind of call). for those cases `literalExpression` is currently the only choice anyway, the others can be written out as json just fine (if you're not picky about ind-strings being reformatted). converting everything into a docstring on export seems very unnecessary considering that we have close to 1000 list-or-attrs examples in nixpkgs and only about 50 that use `literalExpression`.
