From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: make toDerivation x always work when isStorePath x
Date: Mon, 03 May 2021 14:51:52 +0000
Message-ID: <119406.c831311791@nixpkgs.nixlore.dev>
In-Reply-To: <119406@nixpkgs.nixlore.dev>
References: <119406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119406#issuecomment-831311791
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should go the other direction: Make `isStorePath` fail when it was passed a list. While a single-element list kind of makes sense, in general using lists for this doesn't make sense. E.g.

```
nix-repl> lib.isStorePath ["/nix/store/" "foo" "bar"]
true

nix-repl> toString ["/nix/store/" "foo" "bar"]        
"/nix/store/ foo bar"
```
