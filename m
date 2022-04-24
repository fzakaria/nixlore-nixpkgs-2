From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Sun, 24 Apr 2022 12:48:24 +0000
Message-ID: <168175.c1107835019@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1107835019
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the regex-based version will also fail on paths (which are also used in user checks):
```
nix-repl> builtins.match ".*/.*" ./default.nix
error: value is a path while a string was expected

       at «string»:1:1:

            1| builtins.match ".*/.*" ./default.nix
             | ^
            2|

nix-repl> lib.hasInfix "/" ./default.nix    
true
```

looks like we really ought to `toString` the input first :/
