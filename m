From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sun, 16 Oct 2022 11:36:31 +0000
Message-ID: <195562.c1279951569@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279951569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not really in favour of introducing a new ad-hoc format ("JSON with possibly Nix-escaped keys") for something publicly exported like options.json.

The examples are, in general, Nix _expressions_, a data type that does not have a structured representation in JSON.¹
The fact that some, or even many, examples can be represented faithfully using `toJSON` semantics is irrelevant.²

Hence, the only representation exported by the module system should have its defaults represented by Nix strings containing expressions, which are subsequently escaped because that's how JSON represents its strings. Any consumers of this JSON will treat the JSON escapes according to spec, so that those consumers work with strings containing Nix expressions, as intended.

> Attribute sets in the manual's examples do not properly escape keys when are, for example, paths.

Having established how we'll represent our data types, the rest is "boring".
A string representation of the Nix expressions can be acquired with `lib.generators.toPretty {}`; for example:

```nix
nix-repl> lib.generators.toPretty {} { "a.b" = true; "/home/user" = "foo"; }
"{\n  \"/home/user\" = \"foo\";\n  \"a.b\" = true;\n}"

```

¹: We could describe the AST structure in JSON, but that's besides the point.
²: unless we have a use case for specifically these examples and not the others, which I'm fairly confident we don't have. Even then, those use cases should be served by a separate attr, because the majority of use needs the natural string representation of expressions anyway.
