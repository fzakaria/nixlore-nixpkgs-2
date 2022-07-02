From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Sat, 02 Jul 2022 09:42:51 +0000
Message-ID: <176901.c1172870005@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1172870005
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hrm, I thought it did. I guess this changed? From edolstra's thesis, section 4.4:

This is only the case for variable bindings, attribute sets etc. Functions behave like this (utilising the fact that `valueSize` can be (ab)used to observe whether a thunk has been evaluated yet or not):

```
nix-repl> f = x: x

nix-repl> builtins.valueSize (f {})
270130

nix-repl> f {}
{ }

nix-repl> builtins.valueSize (f {})
270130

nix-repl> x = f {}

nix-repl> x
{ }

nix-repl> builtins.valueSize x
32
```

> I think that's the [left inverse](https://en.wikipedia.org/wiki/Left_inverse_function#Left_inverses) of pkgs: pkgs.buildPackages.

It's both: `pkgs.buildPackages.targetPackages == pkgs` and `pkgs.targetPackages.buildPackages == pkgs`.
