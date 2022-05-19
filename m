From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 10:23:54 +0000
Message-ID: <173568.c1131515152@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1131515152
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to point out that in the module system, the recursive check is already done using `mergeDefinitions`, and that's also usable outside of it, e.g.:
```
❯ nix repl
Welcome to Nix 2.8.1. Type :? for help.

nix-repl> :l <nixpkgs/lib>
Added 402 variables.

nix-repl> defs = [ { value = [ (mkIf true "test") ]; file = "default.nix"; } ]                                                        

nix-repl> merged = mergeDefinitions [] (types.listOf types.str) defs

nix-repl> :p merged.mergedValue
[ "test" ]

nix-repl>
```
This then also comes with good error messages.
