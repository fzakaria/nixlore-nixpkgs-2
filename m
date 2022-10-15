From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sat, 15 Oct 2022 13:44:48 +0000
Message-ID: <195562.c1279749030@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279749030
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, you're suggesting that non-`_type`d defaults and examples be rendered as `literalExpression`s by the time they reach `options.json`?

that would be one way to do it. might be nicer to not fix non-literal examples that much though and only escape the attribute names where necessary, essentially justifying the current assumption that attr names of examples are safe to emit as-is. not making everything literal immediately would need less processing in nix and give greater flexibility for renderers. (in fact we may want to at some point push down `literalExpression` nodes to the places they are needed instead of providing examples that use them as opaque strings)
