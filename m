From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix ini generators
Date: Sun, 12 Sep 2021 15:00:31 +0000
Message-ID: <137471.r752168568@nixpkgs.nixlore.dev>
In-Reply-To: <137471@nixpkgs.nixlore.dev>
References: <137471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137471#pullrequestreview-752168568
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm, but there is one small drawback that i didn't realize earlier

before:
```
nix-repl> lib.generators.toGitINI { a.b.type = "derivation"; }
"[a \"b\"]\n\ttype = derivation\n"
```
after:
```
nix-repl> lib.generators.toGitINI { a.b = { type = "derivation"; }; }
error: cannot coerce a set to a string

       at /home/figsoda/.nixpkgs/lib/generators.nix:39:37:

           38|     # convert derivations to store paths
           39|     else if lib.isDerivation v then toString v
             |                                     ^
           40|     # we default to not quoting strings
```
`lib.isDerivation` is not a builtin and only checks if it is an attrset with `{ type = "derivation"; }`, though i doubt that people actually use it as an attrset

`lib.generators.toPretty` suffers from the same problem:
```
nix-repl> lib.generators.toPretty { } { type = "derivation"; }
"<derivation ???>"
```
and `builtins.toJSON` handles it being a builtin function
```
nix-repl> builtins.toJSON { type = "derivation"; }
"{\"type\":\"derivation\"}"
```

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
